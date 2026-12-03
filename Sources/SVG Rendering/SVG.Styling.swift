import RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Styling.Style: SVG.View {
    /// The style sheet as the element's text, with `&`, `<` and `>` escaped,
    /// so it reads the same in a standalone SVG file and in SVG inside HTML.
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Text(self.content) }
            .type(self.type)
            .field("media", self.media)
            .field("title", self.title)
    }
}

extension W3C.SVG.`2`.Scripting.Script: SVG.View {
    /// The script as the element's text, escaped as `style` is.
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let content = self.content {
                SVG.Text(content)
            }
        }
        .href(self.href?.value)
        .type(self.type)
        .field("crossorigin", self.crossorigin)
    }
}
