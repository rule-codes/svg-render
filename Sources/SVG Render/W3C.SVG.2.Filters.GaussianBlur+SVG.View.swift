import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.GaussianBlur {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("stdDeviation", self.stdDeviation?.description)
            .field("edgeMode", self.edgeMode.map(SVG.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.GaussianBlur: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
