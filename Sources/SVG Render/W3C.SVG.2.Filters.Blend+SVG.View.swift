import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Blend {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .field("mode", self.mode.map(SVG.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Blend: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
