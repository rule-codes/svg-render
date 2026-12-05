import Dictionary_Ordered
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.MPath: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .href(self.href?.value)
    }
}
