import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Function {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("type", self.type.map(SVG_Render.spelling(of:)))
            .field("tableValues", self.tableValues?.description)
            .attribute("slope", self.slope)
            .attribute("intercept", self.intercept)
            .attribute("amplitude", self.amplitude)
            .attribute("exponent", self.exponent)
            .attribute("offset", self.offset)
    }
}

extension W3C.SVG.`2`.Filters.Function: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
