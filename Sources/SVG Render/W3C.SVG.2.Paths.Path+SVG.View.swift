import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Paths.Path {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .d(self.d)
            .field("fill-rule", self.fillRule.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Paths.Path: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .d(self.d)
            .field("fill-rule", self.fillRule.map(SVG.spelling(of:)))
    }
}
