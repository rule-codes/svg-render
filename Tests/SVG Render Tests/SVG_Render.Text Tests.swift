import Byte
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG_Render.Text {

    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `renders plain text`() {
                let string = render(SVG_Render.Text("Hello"))
                #expect(string == "Hello")
            }

            @Test
            func `escapes ampersand`() {
                let string = render(SVG_Render.Text("A&B"))
                #expect(string == "A&amp;B")
            }

            @Test
            func `escapes less than sign`() {
                let string = render(SVG_Render.Text("A<B"))
                #expect(string == "A&lt;B")
            }

            @Test
            func `escapes greater than sign`() {
                let string = render(SVG_Render.Text("A>B"))
                #expect(string == "A&gt;B")
            }

            @Test
            func `escapes quotation mark`() {
                let string = render(SVG_Render.Text("A\"B"))
                #expect(string == "A&quot;B")
            }

            @Test
            func `escapes apostrophe`() {
                let string = render(SVG_Render.Text("A'B"))
                #expect(string == "A&apos;B")
            }

            @Test
            func `concatenation combines text`() {
                let string = render(SVG_Render.Text("Hello") + SVG_Render.Text(" World"))
                #expect(string == "Hello World")
            }

            @Test
            func `string literal initialization`() {
                let text: SVG_Render.Text = "Hello"
                let string = render(text)
                #expect(string == "Hello")
            }
        }
    }
}

extension SVG_Render.Text.Test {
    @Suite struct `Edge Case` {

        @Test
        func `empty string renders empty`() {
            let string = render(SVG_Render.Text(""))
            #expect(string.isEmpty)
        }

        @Test
        func `escapes all special characters in sequence`() {
            let string = render(SVG_Render.Text("<script>alert('xss')</script>"))
            #expect(string == "&lt;script&gt;alert(&apos;xss&apos;)&lt;/script&gt;")
        }

        @Test
        func `preserves non-ASCII unicode`() {
            let string = render(SVG_Render.Text("cafe\u{0301}"))
            #expect(string == "cafe\u{0301}")
        }
    }
}
