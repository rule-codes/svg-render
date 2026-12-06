import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite struct `Group Tests` {
    @Suite struct Unit {

        @Test
        func `composes children sequentially`() {
            let string = render(
                SVG_Render.Group {
                    SVG_Render.Text("Hello")
                    SVG_Render.Text(" ")
                    SVG_Render.Text("World")
                }
            )
            #expect(string == "Hello World")
        }

        @Test
        func `single child passes through`() {
            let string = render(
                SVG_Render.Group {
                    SVG_Render.Text("Only")
                }
            )
            #expect(string == "Only")
        }
    }

    @Suite struct `Edge Case` {

        @Test
        func `empty group renders nothing`() {
            let string = render(
                SVG_Render.Group {
                    SVG_Render.Empty()
                }
            )
            #expect(string.isEmpty)
        }
    }
}
