import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.ConvolveMatrix {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("order", self.order?.description)
            .field("kernelMatrix", self.kernelMatrix?.description)
            .attribute("divisor", self.divisor)
            .attribute("bias", self.bias)
            .field("targetX", self.targetX.map(\.description))
            .field("targetY", self.targetY.map(\.description))
            .field("edgeMode", self.edgeMode.map(SVG.spelling(of:)))
            .field("preserveAlpha", self.preserveAlpha.map { $0 ? "true" : "false" })
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ConvolveMatrix: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
