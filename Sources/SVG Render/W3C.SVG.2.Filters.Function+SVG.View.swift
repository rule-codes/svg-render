import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Function {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("type", self.type.map(SVG.spelling(of:)))
            .field("tableValues", self.tableValues?.description)
            .attribute("slope", self.slope)
            .attribute("intercept", self.intercept)
            .attribute("amplitude", self.amplitude)
            .attribute("exponent", self.exponent)
            .attribute("offset", self.offset)
    }
}

extension W3C.SVG.`2`.Filters.Function: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
