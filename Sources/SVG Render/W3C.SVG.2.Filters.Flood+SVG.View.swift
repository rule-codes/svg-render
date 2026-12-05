import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Flood {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("flood-color", self.floodColor?.description)
            .field("flood-opacity", self.floodOpacity?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Flood: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
