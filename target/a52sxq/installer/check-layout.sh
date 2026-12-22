# Sourced in an isolated builder subshell. Arguments are side, directory and build info.
source "$SRC_DIR/target/a52sxq/config.sh" || exit 1
layout_field()
{
    awk -v key="$1=" 'index($0,key)==1 { count++; value=substr($0,length(key)+1) }
        END { if (count==1 && length(value)) print value }' <<< "$2"
}
side=$1
image_dir=$2
info=$3
group_size=$(layout_field super_qti_dynamic_partitions_group_size "$info")
if [[ $(layout_field use_dynamic_partitions "$info") != true ||
      $(layout_field super_partition_group "$info") != qti_dynamic_partitions ||
      $(layout_field super_partition_size "$info") != "$TARGET_SUPER_PARTITION_SIZE" ||
      ! $group_size =~ ^[1-9][0-9]{0,10}$ ||
      $group_size -gt $TARGET_QTI_DYNAMIC_PARTITIONS_SIZE ]]; then
    LOGE "Invalid A52s dynamic partition layout in $side build_info.txt"
    exit 1
fi

# fstab.qcom marks all four as logical first_stage_mount entries.
images=()
used=0
for part in $PARTITIONS_LIST; do
    image="$image_dir/$part.img"
    # Absent optional partitions may be added or removed. Present ones
    # consume group space even if no delta is generated for them.
    case "$part" in
        system|vendor|product|odm) ;;
        *) [[ -e $image || -L $image ]] || continue ;;
    esac
    if [[ ! -f $image || ! -s $image ]]; then
        LOGE "Missing or empty A52s $side image: $part.img"
        exit 1
    fi
    size=$(GET_IMAGE_SIZE "$image") || exit 1
    if [[ ! $size =~ ^[1-9][0-9]{0,10}$ || $((used + size)) -gt $group_size || $((size % 4096)) != 0 ]]; then
        LOGE "Invalid A52s $side image size or group overflow: $part.img ($size bytes)"
        exit 1
    fi
    images+=("$image")
    used=$((used + size))
done
python3 -B "$SRC_DIR/scripts/internal/sparse_layout.py" "${images[@]}" || exit 1
