public import Byte
public import Renderer
public import Renderer_Document

extension Renderer.Document.Conditional: SVG_Render.View where First: SVG_Render.View, Second: SVG_Render.View {
    public typealias Content = Never
    public var body: Never { Self.unrendered }

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        switch svg {
        case .first(let first): First._render(first, into: &buffer, context: &context)
        case .second(let second): Second._render(second, into: &buffer, context: &context)
        }
    }
}
