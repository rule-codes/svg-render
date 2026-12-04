import Dictionary_Ordered
import Formatter
import RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Painting.ClipPath {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Painting.ClipPath: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG.spelling(of:)))
    }
}
