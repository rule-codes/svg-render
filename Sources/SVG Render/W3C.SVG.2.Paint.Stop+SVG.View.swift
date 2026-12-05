import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Paint.Stop {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}

extension W3C.SVG.`2`.Paint.Stop: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}
