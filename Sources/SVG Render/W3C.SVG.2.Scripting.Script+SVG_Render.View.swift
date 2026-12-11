import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Scripting.Script: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) {
            if let content = self.content {
                SVG_Render.Text(content)
            }
        }
        .href(self.href?.value)
        .type(self.type)
        .field("crossorigin", self.crossorigin)
    }
}
