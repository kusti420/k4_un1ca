DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
python3 - "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" <<'PYEOF' || ABORT "Unexpected Settings Apps list decoration"
from pathlib import Path
import hashlib, re, sys

path, = Path(sys.argv[1]).glob('smali*/com/android/settings/applications/manageapplications/ManageApplications$RoundedDecoration.smali')
src = path.read_text()
body, = re.findall(r'^\.method public onDraw\(.*?^\.end method\n', src, re.M | re.S)
digest = hashlib.sha256(body.encode()).hexdigest()
# The bottom fill needs both a gap and a list that cannot scroll down.
# Check the gap first to avoid computing scroll metrics in a full viewport.
if digest == 'ec153e95ebd9653a8a0dc38afa7bb436f46c97be75cb28356ee6a9827891d1a4':
    start = body.index('    :cond_1\n')
    end = body.index('    invoke-virtual {v1, v5}', start)
    # v4 already holds the positive child count. Reuse it for the index.
    fill = body[:start] + """    :cond_1
    add-int/lit8 v5, v4, -0x1

""" + body[end:]
    # Keep v1 as the RecyclerView. v6 is dead after the optional top fill.
    fill = fill.replace("""    move-result v1

    sub-int/2addr v5, v1

    if-ge v4, v5, :cond_4""", """    move-result v6

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_4

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->canScrollVertically(I)Z

    move-result v6

    if-nez v6, :cond_4""")
    src = src.replace(body, fill)
elif digest != '33bbf5d9f27e079b5c5080e67df705967816d3bb7fa8002c55d45c24417dd8cc':
    raise SystemExit('Unknown Apps list bottom fill')

body, = re.findall(r'^\.method public seslOnDispatchDraw\(.*?^\.end method\n', src, re.M | re.S)
digest = hashlib.sha256(body.encode()).hexdigest()
if digest == '9c51fe9ae63292d9680055c9c84e4fde2ace94bdadd60243c12c329d4fe975d7':
    if path.read_text() != src:
        path.write_text(src)
    sys.exit(0)
lazy = digest == 'd7bb81e1512665e74589355b1c8a6b548689a13a1bd77656b70dc9b68fc34a68'
if not lazy and digest != 'b6647b32bb5c3650be2c782e5b7bf767b21595f3b9a309c00ed212ff8aea673f':
    raise SystemExit('Unknown seslOnDispatchDraw implementation')

# Keep the helper local to this dispatch. A configuration change
# between frames must still pick up new resources and activity context.
corner = 'Landroidx/appcompat/util/SeslRoundedCorner;'
fragment = 'Landroidx/fragment/app/Fragment;'
if lazy:
    # The staged .219 class already has the locals and resource setup.
    new, removed = re.subn(r'    if-nez (?:p3|v0|v2), :apps_corner_(15|3|12)\n.*?    :apps_corner_\1\n', '', body, flags=re.S)
    assert removed == 3
else:
    start = body.index('    new-instance p3,')
    end = body.index('    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount')
    setup = body[body.index('    iget-object p0, p0,', start):body.index('    invoke-virtual {p0}', start)]
    init = setup.replace('p0, p0,', 'v6, p0,').replace('check-cast p0,', 'check-cast v6,')
    init += ''.join(f'    const/4 {r}, 0x0\n\n' for r in ('p3', 'v0', 'v2', 'v1', 'v7'))
    new = body[:start].replace('.locals 6', '.locals 9') + init + body[end:]
# One helper per dispatch. Color all four corners once, then select the
# visible mask for each row. Neither the helper nor its context escapes.
for reg, mask in [('p3', 15), ('v0', 3), ('v2', 12)]:
    draw = f'    invoke-virtual {{{reg}, v3, p1}}, {corner}->drawRoundedCorner(Landroid/view/View;Landroid/graphics/Canvas;)V'
    assert new.count(draw) == 1
    jump = f'    const/16 v0, {mask:#x}'
    if mask != 12:
        draw += "\n\n    goto :goto_1"
        jump += "\n\n    goto :apps_corner_draw"
    new = new.replace(draw, jump)
shared = f"""    :apps_corner_draw
    if-nez p3, :apps_corner_ready

    new-instance p3, {corner}

    invoke-virtual {{v6}}, {fragment}->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v8

    invoke-direct {{p3, v8, v7}}, {corner}-><init>(Landroid/content/Context;I)V

    invoke-virtual {{v6}}, {fragment}->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v4, 0x7f060a60

    invoke-virtual {{v8, v4}}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    const/16 v5, 0xf

    invoke-virtual {{p3, v5, v4}}, {corner}->setRoundedCornerColor(II)V

    :apps_corner_ready
    invoke-virtual {{p3, v0}}, {corner}->setRoundedCorners(I)V

    invoke-virtual {{p3, v3, p1}}, {corner}->drawRoundedCorner(Landroid/view/View;Landroid/graphics/Canvas;)V

"""
new = new.replace('    :cond_3', shared + '    :cond_3')
new = new.replace("    goto :goto_0", "    goto/16 :goto_0")
if hashlib.sha256(new.encode()).hexdigest() != '9c51fe9ae63292d9680055c9c84e4fde2ace94bdadd60243c12c329d4fe975d7':
    raise SystemExit('Unexpected generated draw method')
path.write_text(src.replace(body, new))
PYEOF
