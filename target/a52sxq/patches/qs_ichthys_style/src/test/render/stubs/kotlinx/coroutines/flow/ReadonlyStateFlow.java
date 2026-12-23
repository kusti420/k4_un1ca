package kotlinx.coroutines.flow;

/** Renderer stand-in: holds one value, set by the scene. */
public final class ReadonlyStateFlow implements StateFlow {
    public Object value;
    public ReadonlyStateFlow(Object value) { this.value = value; }
    public final Object getValue() { return value; }
}
