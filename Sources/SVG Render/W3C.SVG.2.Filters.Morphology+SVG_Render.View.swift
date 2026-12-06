import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Morphology {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("operator", self.operator.map(SVG_Render.spelling(of:)))
            .field("radius", self.radius?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Morphology: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
