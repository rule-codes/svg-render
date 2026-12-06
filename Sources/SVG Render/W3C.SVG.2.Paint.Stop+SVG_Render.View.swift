import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Stop {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}

extension W3C.SVG.`2`.Paint.Stop: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}
