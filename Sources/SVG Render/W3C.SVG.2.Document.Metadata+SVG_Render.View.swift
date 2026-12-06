import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Document.Metadata {

    /// The metadata element holding `content`, written in another XML vocabulary.
    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
    }
}

extension W3C.SVG.`2`.Document.Metadata: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .field("id", self.id)
    }
}
