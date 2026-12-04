import ASCII
public import Byte
import Dictionary_Ordered

extension SVG {
    public struct Element<Content: SVG.View>: SVG.View {
        let tag: String

        @SVG.Builder public let content: Content?

        public init(tag: String, @SVG.Builder content: () -> Content? = { Never?.none }) {
            self.tag = tag
            self.content = content()
        }
    }
}

extension SVG.Element {
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        if !context.indentation.isEmpty {
            buffer.append(contentsOf: context.configuration.newline)
        }
        buffer.append(contentsOf: context.indentation)

        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.lessThanSign))
        buffer.append(contentsOf: svg.tag.utf8.lazy.map(Byte.init(bitPattern:)))

        context.attributes.forEach { name, value in
            buffer.append(Byte(bitPattern: ASCII.SPACE.sp))
            buffer.append(contentsOf: name.utf8.lazy.map(Byte.init(bitPattern:)))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.equalsSign))
            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.quotationMark))

            for byte in value.utf8.lazy.map(Byte.init(bitPattern:)) {
                switch byte {
                case Byte(bitPattern: ASCII.Character.Graphic.quotationMark):
                    buffer.append(contentsOf: SVG.Escape.quotation)

                case Byte(bitPattern: ASCII.Character.Graphic.apostrophe):
                    buffer.append(contentsOf: SVG.Escape.apostrophe)

                case Byte(bitPattern: ASCII.Character.Graphic.ampersand):
                    buffer.append(contentsOf: SVG.Escape.ampersand)

                case Byte(bitPattern: ASCII.Character.Graphic.lessThanSign):
                    buffer.append(contentsOf: SVG.Escape.less)

                case Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign):
                    buffer.append(contentsOf: SVG.Escape.greater)

                default:
                    buffer.append(byte)
                }
            }

            buffer.append(Byte(bitPattern: ASCII.Character.Graphic.quotationMark))
        }
        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign))

        if let content = svg.content {
            let oldAttributes = context.attributes
            let oldIndentation = context.indentation
            defer {
                context.attributes = oldAttributes
                context.indentation = oldIndentation
            }
            context.attributes.removeAll()
            context.indentation += context.configuration.indentation
            Content._render(content, into: &buffer, context: &context)
        }

        buffer.append(contentsOf: context.configuration.newline)
        buffer.append(contentsOf: context.indentation)
        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.lessThanSign))
        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.slant))
        buffer.append(contentsOf: svg.tag.utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(Byte(bitPattern: ASCII.Character.Graphic.greaterThanSign))
    }

    public var body: Never { Self.unrendered }
}

extension SVG.Element: Sendable where Content: Sendable {}
