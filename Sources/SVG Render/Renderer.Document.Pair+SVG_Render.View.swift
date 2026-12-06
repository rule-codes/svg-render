public import Byte
public import Renderer
public import Renderer_Document

extension Renderer.Document.Pair: SVG_Render.View where First: SVG_Render.View, Second: SVG_Render.View {
    public typealias Content = Never
    public var body: Never { Self.unrendered }

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        let attributes = context.attributes
        First._render(svg.first, into: &buffer, context: &context)
        context.attributes = attributes
        Second._render(svg.second, into: &buffer, context: &context)
        context.attributes = attributes
    }
}
