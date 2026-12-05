import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.DistantLight {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .attribute("azimuth", self.azimuth)
            .attribute("elevation", self.elevation)
    }
}

extension W3C.SVG.`2`.Filters.DistantLight: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
