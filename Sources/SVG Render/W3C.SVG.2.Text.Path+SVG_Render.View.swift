import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Text.Path {

    /// The text path holding its own text followed by `content`, such as `tspan` elements.
    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG_Render.Text(textContent)
            }
            content()
        }
        .href(self.href?.value)
        .field("startOffset", self.startOffset?.description)
        .field("method", self.method.map(SVG_Render.spelling(of:)))
        .field("spacing", self.spacing.map(SVG_Render.spelling(of:)))
        .field("side", self.side.map(SVG_Render.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Text.Path: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
