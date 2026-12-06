import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Gradient.Linear {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG_Render.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG_Render.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Linear: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits.map(SVG_Render.spelling(of:)))
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod.map(SVG_Render.spelling(of:)))
    }
}
