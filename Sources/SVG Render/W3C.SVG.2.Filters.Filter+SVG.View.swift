import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Filter {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .field("filterUnits", self.filterUnits.map(SVG.spelling(of:)))
            .field("primitiveUnits", self.primitiveUnits.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Filters.Filter: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
