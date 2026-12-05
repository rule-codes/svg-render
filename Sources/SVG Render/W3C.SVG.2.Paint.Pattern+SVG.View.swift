import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Pattern {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits.map(SVG.spelling(of:)))
            .field("patternContentUnits", self.patternContentUnits.map(SVG.spelling(of:)))
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Paint.Pattern: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits.map(SVG.spelling(of:)))
            .field("patternContentUnits", self.patternContentUnits.map(SVG.spelling(of:)))
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
