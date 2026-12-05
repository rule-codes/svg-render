import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Scripting.Script: SVG.View {
    /// The script as the element's text, escaped as `style` is.
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let content = self.content {
                SVG.Text(content)
            }
        }
        .href(self.href?.value)
        .type(self.type)
        .field("crossorigin", self.crossorigin)
    }
}
