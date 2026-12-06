public import Byte
import Renderer

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<View: SVG_Render.View>(
        _ view: View,
        configuration: SVG_Render.Context.Configuration? = nil
    ) {
        var buffer = Self()
        var context = SVG_Render.Context(configuration ?? .default)
        View._render(view, into: &buffer, context: &context)
        self = buffer
    }
}

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<View: SVG_Render.View>(
        _ view: View,
        configuration: SVG_Render.Context.Configuration? = nil
    ) async {
        var buffer = Self()
        var context = SVG_Render.Context(configuration ?? .default)
        View._render(view, into: &buffer, context: &context)
        self = buffer
    }
}
