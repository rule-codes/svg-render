import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Styling.Style: SVG_Render.View {
    /// The style sheet as the element's text, with `&`, `<` and `>` escaped,
    /// so it reads the same in a standalone SVG file and in SVG inside HTML.
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Text(self.content) }
            .type(self.type)
            .field("media", self.media)
            .field("title", self.title)
    }
}
