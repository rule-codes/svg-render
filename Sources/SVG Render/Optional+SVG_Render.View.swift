public import Byte

extension Optional: SVG_Render.View where Wrapped: SVG_Render.View {

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        guard let svg else { return }
        Wrapped._render(svg, into: &buffer, context: &context)
    }

    public typealias Content = Never

    public var body: Never { Self.unrendered }
}
