import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Offset {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("dx", self.dx)
            .attribute("dy", self.dy)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Offset: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
