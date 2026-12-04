import Buffer
import Buffer_Linear
import Buffer_Shared
public import Byte
import Dictionary
import Dictionary_Ordered
import Hash_Indexed_Primitive
import Hash_Table_Primitive
import Memory
import Memory_Allocator
import Renderer
import Storage

extension SVG.Context {
    public struct Configuration: Sendable {
        public var indentation: [Byte]
        public var newline: [Byte]

        public init(indentation: String = "", newline: String = "") {
            self.indentation = [Byte](utf8: indentation)
            self.newline = [Byte](utf8: newline)
        }
    }
}
