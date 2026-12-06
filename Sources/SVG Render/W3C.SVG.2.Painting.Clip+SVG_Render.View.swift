import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Painting.Clip {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG_Render.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Painting.Clip: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG_Render.spelling(of:)))
    }
}
