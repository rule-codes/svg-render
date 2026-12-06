import Dictionary_Ordered
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Animation.Animate {

    /// The animation holding `content`, such as a `title` or `desc`.
    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension W3C.SVG.`2`.Animation.Animate: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
