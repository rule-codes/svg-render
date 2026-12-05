import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Document.Symbol {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Document.Symbol: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
