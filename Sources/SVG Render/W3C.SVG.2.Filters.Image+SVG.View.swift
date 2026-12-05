import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Image {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Image: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
