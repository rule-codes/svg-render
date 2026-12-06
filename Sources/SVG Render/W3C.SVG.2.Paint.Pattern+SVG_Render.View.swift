import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Pattern {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits.map(SVG_Render.spelling(of:)))
            .field("patternContentUnits", self.patternContentUnits.map(SVG_Render.spelling(of:)))
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Paint.Pattern: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits.map(SVG_Render.spelling(of:)))
            .field("patternContentUnits", self.patternContentUnits.map(SVG_Render.spelling(of:)))
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
