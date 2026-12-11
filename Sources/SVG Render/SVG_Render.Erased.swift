public import Byte
import Renderer
import Renderer_Document

extension SVG_Render {
    @frozen public struct Erased: SVG_Render.View {
        let renderInto: (inout [Byte], inout SVG_Render.Context) -> Void

        public init<T: SVG_Render.View>(_ base: T) {
            self.renderInto = { bytes, context in T._render(base, into: &bytes, context: &context) }
        }
    }
}

extension SVG_Render.Erased {
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: SVG_Render.Erased,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        var bytes: [Byte] = []
        svg.renderInto(&bytes, &context)
        buffer.append(contentsOf: bytes)
    }

    public typealias Content = Never

    public var body: Never { Self.unrendered }
}

extension SVG_Render.Erased {
    public init<Content: SVG_Render.View>(@Renderer.Document.Builder _ closure: () -> Content) {
        self.init(closure())
    }
}
