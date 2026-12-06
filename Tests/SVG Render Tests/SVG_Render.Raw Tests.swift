import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG_Render.Raw {

    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `renders content verbatim`() {
                let string = render(SVG_Render.Raw("<circle cx=\"50\" cy=\"50\" r=\"40\"/>"))
                #expect(string == "<circle cx=\"50\" cy=\"50\" r=\"40\"/>")
            }

            @Test
            func `does not escape special characters`() {
                let string = render(SVG_Render.Raw("<g><rect/></g>"))
                #expect(string == "<g><rect/></g>")
            }
        }
    }
}

extension SVG_Render.Raw.Test {
    @Suite struct `Edge Case` {

        @Test
        func `empty raw renders empty`() {
            let string = render(SVG_Render.Raw(""))
            #expect(string.isEmpty)
        }
    }
}
