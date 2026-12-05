import Dictionary_Ordered
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.Set {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .field("to", self.to)
            .href(self.href?.value)
            .timing(self.timing)
    }
}

extension W3C.SVG.`2`.Animation.Set: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
