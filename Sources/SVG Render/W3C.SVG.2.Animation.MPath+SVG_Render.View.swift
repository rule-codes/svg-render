import Dictionary_Ordered
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.MPath: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { SVG_Render.Empty() }
            .href(self.href?.value)
    }
}
