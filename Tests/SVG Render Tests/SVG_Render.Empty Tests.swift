import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG_Render.Empty {
    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `renders to empty bytes`() {
                let empty = SVG_Render.Empty()
                let bytes = [Byte](empty)
                #expect(bytes.isEmpty)
            }

            @Test
            func `String representation is empty`() {
                let empty = SVG_Render.Empty()
                let string = String(decoding: [Byte](empty), as: UTF8.self)
                #expect(string.isEmpty)
            }
        }
    }
}

extension SVG_Render.Empty.Test {
    @Suite struct `Edge Case` {

        @Test
        func `multiple empties compose to empty`() {
            let group = SVG_Render.Group {
                SVG_Render.Empty()
                SVG_Render.Empty()
                SVG_Render.Empty()
            }
            let bytes = [Byte](group)
            #expect(bytes.isEmpty)
        }
    }
}
