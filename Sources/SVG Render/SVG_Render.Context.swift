public import Byte
import Renderer

extension SVG_Render {
    // UNFROZEN: the state of a render; it gets fields as rendering grows.
    public struct Context: Sendable {

        public var attributes: Attributes

        public let configuration: SVG_Render.Context.Configuration

        public var indentation: [Byte]
    }
}

extension SVG_Render.Context {
    public init(_ configuration: Configuration = .default) {
        self.attributes = .init()
        self.configuration = configuration
        self.indentation = []
    }
}

extension SVG_Render.Context.Configuration {
    public static let `default` = Self()
    public static let pretty = Self(indentation: "  ", newline: "\n")
}

extension SVG_Render.Context {
    @inlinable
    public func indented() -> SVG_Render.Context {
        var copy = self
        copy.indentation.append(contentsOf: configuration.indentation)
        return copy
    }

    @inlinable
    public func outdented() -> SVG_Render.Context {
        var copy = self
        if copy.indentation.count >= configuration.indentation.count {
            copy.indentation.removeLast(configuration.indentation.count)
        }
        return copy
    }
}
