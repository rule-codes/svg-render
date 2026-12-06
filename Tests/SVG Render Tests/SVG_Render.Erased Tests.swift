import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG_Render.Erased {

    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `type erases text view`() {
                let string = render(SVG_Render.Erased(SVG_Render.Text("Hello")))
                #expect(string == "Hello")
            }

            @Test
            func `type erases element view`() {
                let circle = SVG_Render.Element(tag: "circle") { SVG_Render.Empty() }
                let styled = circle.fill(.named("blue")).stroke(.named("black"))
                let string = render(SVG_Render.Erased(styled))
                #expect(string.contains("<circle"))
                #expect(string.contains("fill=\"blue\""))
            }

            @Test
            func `closure initializer works`() {
                let string = render(
                    SVG_Render.Erased {
                        SVG_Render.Text("From closure")
                    }
                )
                #expect(string == "From closure")
            }
        }
    }
}
