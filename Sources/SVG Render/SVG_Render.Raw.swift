public import Byte

extension SVG_Render {
    @frozen public struct Raw: SVG_Render.View {

        let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension SVG_Render.Raw {

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: svg.content.utf8.lazy.map(Byte.init(bitPattern:)))
    }

    public typealias Content = Never

    public var body: Never { Self.unrendered }
}
