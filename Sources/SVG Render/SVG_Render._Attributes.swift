public import Byte
public import Dictionary_Ordered
import Renderer

extension SVG_Render {
    @frozen public struct _Attributes<Content: SVG_Render.View>: SVG_Render.View {
        let content: Content
        let attributes: SVG_Render.Context.Attributes

        public init(content: Content, attributes: SVG_Render.Context.Attributes) {
            self.content = content
            self.attributes = attributes
        }
    }
}

extension SVG_Render._Attributes {
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        let previousValue = context.attributes
        defer { context.attributes = previousValue }
        for entry in svg.attributes {
            context.attributes.set(entry.key, entry.value)
        }
        Content._render(svg.content, into: &buffer, context: &context)
    }

    public var body: Never { Self.unrendered }
}

extension SVG_Render._Attributes {
    public func attribute(_ name: String, _ value: String? = "") -> SVG_Render._Attributes<Content> {
        var newAttributes = self.attributes
        if let value {
            newAttributes.set(name, value)
        }
        return SVG_Render._Attributes(content: content, attributes: newAttributes)
    }
}
