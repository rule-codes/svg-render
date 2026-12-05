import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Text.TSpan {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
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

extension W3C.SVG.`2`.Text.TSpan: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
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
