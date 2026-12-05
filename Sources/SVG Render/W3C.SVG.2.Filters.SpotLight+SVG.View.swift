import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.SpotLight {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .attribute("x", self.x)
            .attribute("y", self.y)
            .attribute("z", self.z)
            .attribute("pointsAtX", self.pointsAtX)
            .attribute("pointsAtY", self.pointsAtY)
            .attribute("pointsAtZ", self.pointsAtZ)
            .attribute("specularExponent", self.specularExponent)
            .attribute("limitingConeAngle", self.limitingConeAngle)
    }
}

extension W3C.SVG.`2`.Filters.SpotLight: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
