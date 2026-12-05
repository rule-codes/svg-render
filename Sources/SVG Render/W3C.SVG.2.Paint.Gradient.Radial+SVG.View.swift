import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Gradient.Radial {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("cx", self.cx?.description)
            .field("cy", self.cy?.description)
            .field("r", self.r?.description)
            .field("fx", self.fx?.description)
            .field("fy", self.fy?.description)
            .field("fr", self.fr?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Radial: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("cx", self.cx?.description)
            .field("cy", self.cy?.description)
            .field("r", self.r?.description)
            .field("fx", self.fx?.description)
            .field("fy", self.fy?.description)
            .field("fr", self.fr?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG.spelling(of:)))
    }
}
