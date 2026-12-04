public import W3C_SVG

extension W3C.SVG.`2`.Document.Description: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Text(self.content) }
    }
}
