import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Painting.Clip {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Painting.Clip: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits.map(SVG.spelling(of:)))
    }
}
