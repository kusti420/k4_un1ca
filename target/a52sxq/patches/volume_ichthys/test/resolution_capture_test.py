"""Non-device controls for the report 11717 window parser."""
from resolution import TITLES, panel

for title in TITLES:
    sample = f"""  Window #4 Window{{abc u0 {title}}}:
    mDisplayId=0 rootTaskId=7
    mAttrs={{(0,500)(wrapxwrap) gr=TOP RIGHT}}
    Frames: frame=[800,500][1080,1100]
    isOnScreen=true
"""
    assert panel(sample) == (title, 500, 500, 1100)
    for bad in (sample+sample, sample.replace('=true','=false'),
                sample.replace('Id=0','Id=1'), sample.replace(title,'Other'),
                sample.replace('frame=', 'absent='), sample.replace('500)', '?)')):
        try:
            panel(bad)
        except ValueError:
            continue
        raise AssertionError('ambiguous capture accepted')
print('3 panel owners and 18 negative controls passed')
