import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Composite {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .field("operator", self.operator.map(SVG.spelling(of:)))
            .attribute("k1", self.k1)
            .attribute("k2", self.k2)
            .attribute("k3", self.k3)
            .attribute("k4", self.k4)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Composite: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
