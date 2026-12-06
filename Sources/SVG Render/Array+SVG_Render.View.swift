public import Byte

extension Array: SVG_Render::SVG_Render.View where Element: SVG_Render::SVG_Render.View {
    public typealias Content = Never
    public var body: Never { Self.unrendered }

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render::SVG_Render.Context
    ) where Buffer.Element == Byte {
        for element in svg {
            Element._render(element, into: &buffer, context: &context)
        }
    }
}
