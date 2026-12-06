import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

@Suite struct `View Tests` {
    @Suite struct Unit {

        @Test
        func `Optional none renders empty`() {
            let view: SVG_Render.Text? = nil
            let bytes = [Byte](view)
            #expect(bytes.isEmpty)
        }

        @Test
        func `Optional some renders content`() {
            let view: SVG_Render.Text? = SVG_Render.Text("Present")
            let string = render(view)
            #expect(string == "Present")
        }

        @Test
        func `Array of views renders all`() {
            let views: [SVG_Render.Text] = [SVG_Render.Text("A"), SVG_Render.Text("B"), SVG_Render.Text("C")]
            let string = render(views)
            #expect(string == "ABC")
        }

        @Test
        func `custom view delegates to body`() {
            struct TwoTexts: SVG_Render.View {
                var body: some SVG_Render.View {
                    SVG_Render.Group {
                        SVG_Render.Text("One")
                        SVG_Render.Text("Two")
                    }
                }
            }

            let string = render(TwoTexts())
            #expect(string == "OneTwo")
        }
    }

    @Suite struct `Edge Case` {

        @Test
        func `empty array renders nothing`() {
            let views: [SVG_Render.Text] = []
            let bytes = [Byte](views)
            #expect(bytes.isEmpty)
        }

        @Test
        func `deeply nested groups flatten`() {
            let view = SVG_Render.Group {
                SVG_Render.Group {
                    SVG_Render.Group {
                        SVG_Render.Text("Deep")
                    }
                }
            }
            let string = render(view)
            #expect(string == "Deep")
        }
    }
}
