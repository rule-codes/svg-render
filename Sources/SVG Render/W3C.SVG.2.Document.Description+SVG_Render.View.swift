public import W3C_SVG

extension W3C.SVG.`2`.Document.Description: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Text(self.content) }
    }
}
