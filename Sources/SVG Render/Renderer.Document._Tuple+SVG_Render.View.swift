public import Byte
public import Renderer
public import Renderer_Document

#if !hasFeature(Embedded)
    extension Renderer.Document._Tuple: SVG_Render.View where repeat each Content: SVG_Render.View {
        public typealias Content = Never
        public var body: Never { Self.unrendered }

        public static func _render<Buffer: RangeReplaceableCollection>(
            _ svg: Self,
            into buffer: inout Buffer,
            context: inout SVG_Render.Context
        ) where Buffer.Element == Byte {
            func render<T: SVG_Render.View>(_ element: T) {
                let oldAttributes = context.attributes
                defer { context.attributes = oldAttributes }
                T._render(element, into: &buffer, context: &context)
            }
            repeat render(each svg.content)
        }
    }
#endif
