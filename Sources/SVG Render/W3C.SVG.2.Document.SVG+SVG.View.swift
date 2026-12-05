import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Document.SVG {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension W3C.SVG.`2`.Document.SVG: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}
