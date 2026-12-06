import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Filter {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .field("filterUnits", self.filterUnits.map(SVG_Render.spelling(of:)))
            .field("primitiveUnits", self.primitiveUnits.map(SVG_Render.spelling(of:)))
    }
}

extension W3C.SVG.`2`.Filters.Filter: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
