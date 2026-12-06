import Byte
import Dictionary_Ordered
import SVG_Render
import Testing

private func render(_ view: some SVG_Render.View) -> String {
    String(decoding: [Byte](view), as: UTF8.self)
}

extension SVG_Render.Context {
    @Suite struct Test {
        @Suite struct Unit {

            @Test
            func `default configuration has no indentation`() {
                let context = SVG_Render.Context()
                #expect(context.configuration.indentation.isEmpty)
                #expect(context.configuration.newline.isEmpty)
            }

            @Test
            func `pretty configuration has indentation and newline`() {
                let context = SVG_Render.Context(.pretty)
                #expect(!context.configuration.indentation.isEmpty)
                #expect(!context.configuration.newline.isEmpty)
            }

            @Test
            func `indented increases indentation level`() {
                let context = SVG_Render.Context(.pretty)
                let indented = context.indented()
                #expect(indented.indentation.count > context.indentation.count)
            }

            @Test
            func `outdented decreases indentation level`() {
                let context = SVG_Render.Context(.pretty)
                let indented = context.indented()
                let outdented = indented.outdented()
                #expect(outdented.indentation.count == context.indentation.count)
            }

            @Test
            func `attributes start empty`() {
                let context = SVG_Render.Context()
                #expect(context.attributes.isEmpty)
            }
        }
    }
}

extension SVG_Render.Context.Test {
    @Suite struct `Edge Case` {

        @Test
        func `outdented at root level does not underflow`() {
            let context = SVG_Render.Context(.pretty)
            let outdented = context.outdented()
            #expect(outdented.indentation.isEmpty)
        }

        @Test
        func `custom configuration preserves settings`() {
            let config = SVG_Render.Context.Configuration(
                indentation: "\t",
                newline: "\r\n"
            )
            let context = SVG_Render.Context(config)
            #expect(context.configuration.indentation == [Byte](utf8: "\t"))
            #expect(context.configuration.newline == [Byte](utf8: "\r\n"))
        }
    }
}
