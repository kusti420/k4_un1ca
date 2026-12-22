SEPOLICY="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"

sed -i \
    -e "/^(allow init init_exec\b/ s/)))/ execute_no_trans)))/" \
    -e "/^(typeattributeset exec_type\b/ s/))/vbmeta_props_exec ))/" \
    -e "/^(typeattributeset file_type\b/ s/))/vbmeta_props_exec ))/" \
    -e "/^(typeattributeset system_file_type\b/ s/))/vbmeta_props_exec ))/" \
    -e "/^(typeattributeset domain\b/ s/))/vbmeta_props ))/" \
    "$SEPOLICY"

# Legacy preference migration uses this domain and init_props.
cat <<'EOF' >> "$SEPOLICY"
; Domain used by the persisted preference migration
; types
(type vbmeta_props)
(roletype object_r vbmeta_props)
(type vbmeta_props_exec)
(roletype object_r vbmeta_props_exec)
; init -> vbmeta_props_exec -> vbmeta_props
(typetransition init vbmeta_props_exec process vbmeta_props)
(allow init vbmeta_props (process (transition)))
(allow init vbmeta_props (process (rlimitinh siginh)))
(dontaudit init vbmeta_props (process (noatsecure)))
(allow init vbmeta_props (fd (use)))
; vbmeta_props -> init_exec -> init
(typetransition vbmeta_props init_exec process init)
(allow vbmeta_props init (process (transition)))
(allow vbmeta_props init (process (rlimitinh siginh)))
(dontaudit vbmeta_props init (process (noatsecure)))
; allow calling init_exec by escalating when needed
(allow init vbmeta_props_exec (file (read open execute getattr map)))
(allow vbmeta_props init_exec (file (read open execute getattr map)))
; allow calling system binaries without domain change
(allow vbmeta_props shell_exec (file (read open execute getattr map execute_no_trans)))
(allow vbmeta_props system_file (file (read open execute getattr map execute_no_trans)))
(allow vbmeta_props toolbox_exec (file (read open execute getattr map execute_no_trans)))
(allow vbmeta_props vbmeta_props_exec (file (entrypoint read open execute getattr map)))
EOF


unset SEPOLICY
