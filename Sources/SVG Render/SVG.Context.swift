public import Buffer
public import Buffer_Linear
public import Buffer_Shared
public import Byte
public import Dictionary
public import Dictionary_Ordered
public import Hash_Indexed_Primitive
public import Hash_Table_Primitive
public import Memory
public import Memory_Allocator
import Renderer
public import Storage

extension SVG {
    public struct Context: Sendable {

        public var attributes: Attributes

        public let configuration: SVG.Context.Configuration

        public var indentation: [Byte]
    }
}

extension SVG.Context {
    public init(_ configuration: Configuration = .default) {
        self.attributes = .init()
        self.configuration = configuration
        self.indentation = []
    }
}

extension SVG.Context.Configuration {
    public static let `default` = Self()
    public static let pretty = Self(indentation: "  ", newline: "\n")
}

extension SVG.Context {
    @inlinable
    public func indented() -> SVG.Context {
        var copy = self
        copy.indentation.append(contentsOf: configuration.indentation)
        return copy
    }

    @inlinable
    public func outdented() -> SVG.Context {
        var copy = self
        if copy.indentation.count >= configuration.indentation.count {
            copy.indentation.removeLast(configuration.indentation.count)
        }
        return copy
    }
}

extension SVG.Context {

    public typealias Attributes = __DictionaryOrdered<
        Buffer<Hash.Indexed<Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<Hash.Entry<String, String>>>.Linear>>.Shared
    >
}
