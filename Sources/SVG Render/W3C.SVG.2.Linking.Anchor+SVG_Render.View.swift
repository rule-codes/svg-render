import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Linking.Anchor {

    /// The link holding `content`: the drawn content becomes the link's clickable area.
    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .target(self.target)
            .download(self.download)
            .field("ping", self.ping)
            .rel(self.rel)
            .hreflang(self.hreflang)
            .type(self.type)
            .field("referrerpolicy", self.referrerpolicy)
    }
}

extension W3C.SVG.`2`.Linking.Anchor: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
