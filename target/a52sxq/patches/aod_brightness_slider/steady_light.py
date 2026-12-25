"""AOD light: one panel mode from the end of the screen-off fade on, and the sensor hub's light index reaches SystemUI.
usage: steady_light.py sysui|framework DECODED_DIR [K4AodIndex.smali]   (running it twice changes nothing)

sysui: AODService asks for DOZE_AOD a fixed 4 s after the start of the fade (AlwaysOnDisplayEx, "enterDozeDelay=4000";
stock A52s One UI 6.1: 6 s). Until then DozeScreenState kept the display ON for DOZE_TRANSITION_ENDED, although the fade was over, and
only then the panel entered its low-power mode, seen as a jump in light. DozeMachine takes DOZE_TRANSITION_ENDED only from
INITIALIZED, so that state now asks for the display state of DOZE_AOD itself. The late DOZE_AOD then changes nothing.
"""
import glob, os, re, sys

DOZE = "com/android/systemui/doze/"
STATE_HOOK = ("    invoke-static {p0, p2}, Lcom/android/systemui/doze/AODBrightnessSlider;->state(Lcom/android/systemui/doze/"
              "AODScreenBrightness;Lcom/android/systemui/doze/DozeMachine$State;)V\n\n")
EVENT_HOOK = ("    invoke-static {p1}, Lcom/samsung/android/hardware/context/K4AodIndex;->event("
              "Lcom/samsung/android/hardware/context/SemContextEvent;)V\n\n")

def one(root, rel):
    hits = glob.glob(root + "/smali*/" + glob.escape(rel))
    assert len(hits) == 1, (rel, hits)
    return hits[0]

def method(text, head):
    m = re.search(r"^" + re.escape(head) + r"\n.*?^\.end method\n", text, re.M | re.S)
    assert m and text.count("\n" + head + "\n") == 1, head
    return m.group(0)

def ordinals(root):
    text = open(one(root, DOZE + "DozeMachine$State.smali")).read()
    names = re.findall(r'const-string(?:/jumbo)? v\d+, "([A-Z_]+)"', text)
    assert len(names) == len(set(names)) == 19, names
    return {n: i for i, n in enumerate(names)}

def switch(body):
    """[label for each state], in enum order"""
    m = re.search(r"\.packed-switch 0x0\n((?:\s+:pswitch_\w+\n)+)\s+\.end packed-switch", body)
    assert m and body.count(".packed-switch") == 1, "display state table"
    return m, m.group(1).split()

def sysui(root):
    path = one(root, DOZE + "DozeScreenState.smali")
    text = open(path).read()
    body = method(text, ".method public final transitionTo(Lcom/android/systemui/doze/DozeMachine$State;Lcom/android/systemui/doze/DozeMachine$State;)V")
    m, rows = switch(body)
    o = ordinals(root)
    assert len(rows) == len(o), rows
    end, aod = o["DOZE_TRANSITION_ENDED"], o["DOZE_AOD"]
    assert re.search(r"^    " + rows[aod] + r"\n(?:    \.line \d+\n)?    sget-boolean v0, Lcom/android/systemui/LsRune;->AOD_DOZE_AP_SLEEP:Z", body, re.M), "DOZE_AOD row"
    assert rows[end] in (rows[o["DOZE_DISPLAY_STATE_ON"]], rows[aod]), "DOZE_TRANSITION_ENDED row"
    rows[end] = rows[aod]
    new = body[:m.start(1)] + "".join("        %s\n" % r for r in rows) + body[m.end(1):]
    open(path, "w").write(text.replace(body, new))

    path = one(root, DOZE + "AODScreenBrightness.smali")
    text = open(path).read()
    head = ".method public final transitionTo(Lcom/android/systemui/doze/DozeMachine$State;Lcom/android/systemui/doze/DozeMachine$State;)V"
    body = method(text, head)
    first = "    sget-object p1, Lcom/android/systemui/doze/AODScreenBrightness$WhenMappings;->$EnumSwitchMapping$0:[I\n"
    assert body.count(first) == 1, "AODScreenBrightness.transitionTo"
    if STATE_HOOK not in body:
        text = text.replace(body, body.replace(first, STATE_HOOK + first))
    assert text.count(STATE_HOOK) == 1
    open(path, "w").write(text)

def framework(root, helper):
    path = one(root, "com/samsung/android/hardware/context/SemContextManager$ListenerDelegate$1.smali")
    text = open(path).read()
    call = "    invoke-interface {p0, p1}, Lcom/samsung/android/hardware/context/SemContextListener;->onSemContextChanged(Lcom/samsung/android/hardware/context/SemContextEvent;)V\n"
    assert text.count(call) == 1, "SemContextManager dispatch"
    if EVENT_HOOK not in text:
        text = text.replace(call, EVENT_HOOK + call)
    assert text.count(EVENT_HOOK + call) == 1
    open(path, "w").write(text)
    open(os.path.join(os.path.dirname(path), "K4AodIndex.smali"), "w").write(open(helper).read())

if __name__ == "__main__":
    if sys.argv[1] == "sysui": sysui(sys.argv[2])
    elif sys.argv[1] == "framework": framework(sys.argv[2], sys.argv[3])
    else: sys.exit(__doc__)
    print("  - AOD light: %s patched" % sys.argv[1])
