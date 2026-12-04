public import Byte

extension Array: SVG_Render::SVG.View where Element: SVG_Render::SVG.View {
    public typealias Content = Never
    public var body: Never { Self.unrendered }

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render::SVG.Context
    ) where Buffer.Element == Byte {
        for element in svg {
            Element._render(element, into: &buffer, context: &context)
        }
    }
}
