import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.SpotLight {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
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

extension W3C.SVG.`2`.Filters.SpotLight: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
