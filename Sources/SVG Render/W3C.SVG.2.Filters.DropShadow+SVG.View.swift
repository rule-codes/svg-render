import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.DropShadow {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("dx", self.dx)
            .attribute("dy", self.dy)
            .field("stdDeviation", self.stdDeviation?.description)
            .field("flood-color", self.floodColor?.description)
            .field("flood-opacity", self.floodOpacity?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DropShadow: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
