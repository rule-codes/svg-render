import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.DisplacementMap {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .attribute("scale", self.scale)
            .field("xChannelSelector", self.xChannelSelector.map(SVG.spelling(of:)))
            .field("yChannelSelector", self.yChannelSelector.map(SVG.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
