import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.DisplacementMap {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .attribute("scale", self.scale)
            .field("xChannelSelector", self.xChannelSelector.map(SVG_Render.spelling(of:)))
            .field("yChannelSelector", self.yChannelSelector.map(SVG_Render.spelling(of:)))
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
