import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Embedded.Image {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Embedded.Image: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
