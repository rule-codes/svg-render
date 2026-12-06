import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Turbulence {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("baseFrequency", self.baseFrequency?.description)
            .field("numOctaves", self.numOctaves.map(\.description))
            .attribute("seed", self.seed)
            .field("stitchTiles", self.stitchTiles.map(SVG_Render.spelling(of:)))
            .field("type", self.type.map(SVG_Render.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Turbulence: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
