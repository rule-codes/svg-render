import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Gradient.Linear {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Linear: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG.spelling(of:)))
    }
}
