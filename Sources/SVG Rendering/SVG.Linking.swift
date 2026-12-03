import RFC_3987
public import SVG_Standard

extension SVG_Standard::SVG_Standard.Linking.Anchor {

    /// The link holding `content`: the drawn content becomes the link's clickable area.
    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .target(self.target)
            .download(self.download)
            .field("ping", self.ping)
            .rel(self.rel)
            .hreflang(self.hreflang)
            .type(self.type)
            .field("referrerpolicy", self.referrerpolicy)
    }
}

extension SVG_Standard::SVG_Standard.Linking.Anchor: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Linking.View: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
