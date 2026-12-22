"""Coalesce only successful App info button refreshes in one list notification."""
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])
app = 'Lcom/android/settings/applications/appinfo/'
state = 'Lcom/android/settingslib/applications/ApplicationsState'
handler = state + '$MainHandler;'
button = app + 'AppButtonsPreferenceController;'
dashboard = app + 'AppInfoDashboardFragment;'
token = handler + '->k4ListToken:Ljava/lang/Object;'
receiver = handler + '->k4ListReceiver:Ljava/lang/Object;'
last = button + '->k4LastListToken:Ljava/lang/Object;'

def change(text, old, new):
    # Also validate on repeated runs. Never silently accept a partial splice.
    if text.count(new) == 1:
        return text
    if text.count(old) != 1 or text.count(new):
        raise ValueError(f'Expected unique site for {old[:100]}')
    return text.replace(old, new)

def method(text, name):
    block, = re.findall(r'^\.method [^\n]* ' + re.escape(name) + r'\n.*?^\.end method', text, re.M | re.S)
    return block

# The handler's list loop uses p0, p1, v0 and v3. Preserve the handler before
# p0 becomes the active session list. A plain token never retains a listener.
def dispatch(text):
    text = change(text, '# instance fields', '''# instance fields
.field public k4ListToken:Ljava/lang/Object;
.field public k4ListReceiver:Ljava/lang/Object;''')
    old = method(text, 'handleMessage(Landroid/os/Message;)V')
    first = f'    :pswitch_8\n    iget-object p0, p0, {handler}->this$0:{state};'
    call = f'invoke-interface {{v0}}, {state}$Callbacks;->onPackageListChanged()V'
    site = f'    {call}\n\n    goto :goto_b'
    start = f'''    :pswitch_8
    move-object v4, p0
    new-instance v5, Ljava/lang/Object;
    invoke-direct {{v5}}, Ljava/lang/Object;-><init>()V
    iget-object p0, p0, {handler}->this$0:{state};'''
    restore = f'''    iput-object v6, v4, {token}
    iput-object v7, v4, {receiver}'''
    wrapped = f'''    iget-object v6, v4, {token}
    iget-object v7, v4, {receiver}
    iput-object v5, v4, {token}
    iput-object v0, v4, {receiver}
    :k4_start
    {call}
    :k4_end
    .catchall {{:k4_start .. :k4_end}} :k4_throw
{restore}
    goto :goto_b

    :k4_throw
    move-exception v8
{restore}
    throw v8'''
    block = change(change(old, first, start), site, wrapped)
    loop = block.split('    :pswitch_8\n')[1].split('    :pswitch_9\n')[0]
    if ('.locals 9\n' not in block or loop.count(call) != 1
            or re.search(r'\bv[4-8]\b', loop.split('->this$0:')[1].split(wrapped)[0])):
        raise ValueError('Package list loop registers or delivery changed')
    return change(text, old, block)

# The main thread delivers both sessions synchronously. Calls outside this
# exact callback, or after a failed refresh, must still use Samsung's path.
helper = f"""
.method public final k4RefreshForList(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, {button}->mState:{state};
    if-eqz v0, :plain
    iget-object v0, v0, {state};->mMainHandler:{handler}
    if-eqz v0, :plain
    iget-object v1, v0, {receiver}
    if-ne v1, p1, :plain
    iget-object v0, v0, {token}
    if-eqz v0, :plain
    iget-object v1, p0, {last}
    if-eq v1, v0, :done
    invoke-virtual {{p0}}, {button}->refreshUi()Z
    move-result v1
    if-eqz v1, :done
    iput-object v0, p0, {last}
    :done
    return-void

    :plain
    invoke-virtual {{p0}}, {button}->refreshUi()Z
    return-void
.end method
"""

def route(text, name, reg):
    old = method(text, name)
    call = f'    invoke-virtual {{{reg}}}, {button}->refreshUi()Z\n\n    :cond_'
    new = f'    invoke-virtual {{{reg}, p0}}, {button}->k4RefreshForList(Ljava/lang/Object;)V\n\n    :cond_'
    return change(text, old, change(old, call, new))

def buttons(text):
    text = route(text, 'onPackageListChanged()V', 'p0')
    text = change(text, '# instance fields', '''# instance fields
.field private k4LastListToken:Ljava/lang/Object;''')
    if f'.field mState:{state};\n' not in text:
        raise ValueError('Button state owner changed')
    if '.method public final k4RefreshForList(' in text:
        if text.count(helper) != 1:
            raise ValueError('Button helper changed')
        return text
    return text + helper

owner, = root.glob('smali*/' + state[1:] + '.smali')
if f'.field public final mMainHandler:{handler}\n' not in owner.read_text():
    raise ValueError('Main handler owner changed')
changes = {}
for cls, edit in [(handler, dispatch), (button, buttons),
                  (dashboard, lambda s: route(s, 'refreshUi()Z', 'v0'))]:
    path, = root.glob('smali*/' + cls[1:-1] + '.smali')
    changes[path] = edit(path.read_text())
for path, text in changes.items():
    path.write_text(text)
