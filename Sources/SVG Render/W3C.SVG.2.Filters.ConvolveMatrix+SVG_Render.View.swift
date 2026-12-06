import IETF_RFC_3987
import Renderer
import Renderer_Document
public import W3C_SVG

extension W3C.SVG.`2`.Filters.ConvolveMatrix {

    public func callAsFunction<Content: SVG_Render.View>(
        @Renderer.Document.Builder _ content: () -> Content = { SVG_Render.Empty() }
    ) -> some SVG_Render.View {
        SVG_Render.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("order", self.order?.description)
            .field("kernelMatrix", self.kernelMatrix?.description)
            .attribute("divisor", self.divisor)
            .attribute("bias", self.bias)
            .field("targetX", self.targetX.map(\.description))
            .field("targetY", self.targetY.map(\.description))
            .field("edgeMode", self.edgeMode.map(SVG_Render.spelling(of:)))
            .field("preserveAlpha", self.preserveAlpha.map { $0 ? "true" : "false" })
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ConvolveMatrix: SVG_Render.View {
    public var body: some SVG_Render.View {
        self { SVG_Render.Empty() }
    }
}
