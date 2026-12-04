import Dictionary_Ordered
import RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.AnimateTransform {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .field("type", self.type.map(SVG.spelling(of:)))
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension W3C.SVG.`2`.Animation.AnimateTransform: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
