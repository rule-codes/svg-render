import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Turbulence {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("baseFrequency", self.baseFrequency?.description)
            .field("numOctaves", self.numOctaves.map(\.description))
            .attribute("seed", self.seed)
            .field("stitchTiles", self.stitchTiles.map(SVG.spelling(of:)))
            .field("type", self.type.map(SVG.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Turbulence: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
