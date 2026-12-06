import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.GaussianBlur {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("stdDeviation", self.stdDeviation?.description)
            .field("edgeMode", self.edgeMode.map(SVG_Render.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.GaussianBlur: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
