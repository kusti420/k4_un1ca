package kotlinx.coroutines.flow;

/** Renderer stand-in: holds one value. */
public final class StateFlowImpl implements StateFlow {
    private Object value;
    public StateFlowImpl(Object value) { this.value = value; }
    public final Object getValue() { return value; }
    public final void setValue(Object value) { this.value = value; }
}
