public import SVG_Standard

extension SVG_Standard::SVG_Standard.Document.Title: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Text(self.content) }
    }
}

extension SVG_Standard::SVG_Standard.Document.Description: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Text(self.content) }
    }
}

extension SVG_Standard::SVG_Standard.Document.Metadata {

    /// The metadata element holding `content`, written in another XML vocabulary.
    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
    }
}

extension SVG_Standard::SVG_Standard.Document.Metadata: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
    }
}
