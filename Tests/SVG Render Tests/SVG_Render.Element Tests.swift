import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite struct `Element Tests` {
    @Suite struct Unit {

        @Test
        func `renders element with tag`() {
            let element = SVG_Render.Element(tag: "circle") { SVG_Render.Empty() }
            let string = render(element)
            #expect(string == "<circle></circle>")
        }

        @Test
        func `renders element with text content`() {
            let element = SVG_Render.Element(tag: "g") { SVG_Render.Text("inner") }
            let string = render(element)
            #expect(string == "<g>inner</g>")
        }

        @Test
        func `renders element with presentation attributes`() {
            let rect = SVG_Render.Element(tag: "rect") { SVG_Render.Empty() }
            let styled = rect.fill(.named("blue")).stroke(.named("black"))
            let string = render(styled)
            #expect(string.contains("<rect"))
            #expect(string.contains("fill=\"blue\""))
            #expect(string.contains("stroke=\"black\""))
        }
    }

    @Suite struct `Edge Case` {

        @Test
        func `attributes escape markup and preserve Unicode bytes`() {
            let element = SVG_Render.Element(tag: "g") { SVG_Render.Empty() }.fill(.named("\"'&<>é🙂"))
            let bytes = [Byte](element)
            #expect(
                bytes.map(\.bitPattern)
                    == Array("<g fill=\"&quot;&apos;&amp;&lt;&gt;é🙂\"></g>".utf8)
            )
        }

        @Test
        func `nested elements render correctly`() {
            let inner = SVG_Render.Element(tag: "circle") { SVG_Render.Empty() }
            let styled = inner.fill(.named("red"))
            let outer = SVG_Render.Element(tag: "svg") { styled }
            let string = render(outer)
            #expect(string.contains("<svg>"))
            #expect(string.contains("<circle"))
            #expect(string.contains("</circle>"))
            #expect(string.contains("</svg>"))
        }

        @Test
        func `element with empty content`() {
            let element = SVG_Render.Element(tag: "defs") { SVG_Render.Empty() }
            let string = render(element)
            #expect(string == "<defs></defs>")
        }
    }
}
