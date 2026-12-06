import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Text.TSpan {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG_Render.Text(textContent)
            }
            content()
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension W3C.SVG.`2`.Text.TSpan: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG_Render.Text(textContent)
            }
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}
