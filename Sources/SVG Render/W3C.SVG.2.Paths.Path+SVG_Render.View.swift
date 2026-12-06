import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paths.Path {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .d(self.d)
            .field("fill-rule", self.fillRule.map(SVG_Render.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Paths.Path: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .d(self.d)
            .field("fill-rule", self.fillRule.map(SVG_Render.spelling(of:)))
    }
}
