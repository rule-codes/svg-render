import RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Text.TextPath {

    /// The text path holding its own text followed by `content`, such as `tspan` elements.
    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
            }
            content()
        }
        .href(self.href?.value)
        .field("startOffset", self.startOffset?.description)
        .field("method", self.method?.rawValue)
        .field("spacing", self.spacing?.rawValue)
        .field("side", self.side?.rawValue)
    }
}

extension W3C.SVG.`2`.Text.TextPath: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
