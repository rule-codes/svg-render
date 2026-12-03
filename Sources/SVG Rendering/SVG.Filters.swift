import RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Filters.Filter {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .field("filterUnits", self.filterUnits?.rawValue)
            .field("primitiveUnits", self.primitiveUnits?.rawValue)
    }
}

extension W3C.SVG.`2`.Filters.Filter: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Blend {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .field("mode", self.mode?.rawValue)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Blend: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.ColorMatrix {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("type", self.type?.rawValue)
            .field("values", self.values?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ColorMatrix: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.ComponentTransfer {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ComponentTransfer: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Composite {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .field("operator", self.operator?.rawValue)
            .attribute("k1", self.k1)
            .attribute("k2", self.k2)
            .attribute("k3", self.k3)
            .attribute("k4", self.k4)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Composite: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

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
            .field("targetX", self.targetX.map { String($0) })
            .field("targetY", self.targetY.map { String($0) })
            .field("edgeMode", self.edgeMode?.rawValue)
            .field("preserveAlpha", self.preserveAlpha.map { $0 ? "true" : "false" })
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.ConvolveMatrix: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.DiffuseLighting {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("surfaceScale", self.surfaceScale)
            .attribute("diffuseConstant", self.diffuseConstant)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DiffuseLighting: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.SpecularLighting {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("surfaceScale", self.surfaceScale)
            .attribute("specularConstant", self.specularConstant)
            .attribute("specularExponent", self.specularExponent)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.SpecularLighting: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.DistantLight {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .attribute("azimuth", self.azimuth)
            .attribute("elevation", self.elevation)
    }
}

extension W3C.SVG.`2`.Filters.DistantLight: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.PointLight {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .attribute("x", self.x)
            .attribute("y", self.y)
            .attribute("z", self.z)
    }
}

extension W3C.SVG.`2`.Filters.PointLight: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.SpotLight {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .attribute("x", self.x)
            .attribute("y", self.y)
            .attribute("z", self.z)
            .attribute("pointsAtX", self.pointsAtX)
            .attribute("pointsAtY", self.pointsAtY)
            .attribute("pointsAtZ", self.pointsAtZ)
            .attribute("specularExponent", self.specularExponent)
            .attribute("limitingConeAngle", self.limitingConeAngle)
    }
}

extension W3C.SVG.`2`.Filters.SpotLight: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("in2", self.in2?.description)
            .attribute("scale", self.scale)
            .field("xChannelSelector", self.xChannelSelector?.rawValue)
            .field("yChannelSelector", self.yChannelSelector?.rawValue)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.DropShadow {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("dx", self.dx)
            .attribute("dy", self.dy)
            .field("stdDeviation", self.stdDeviation?.description)
            .field("flood-color", self.floodColor?.description)
            .field("flood-opacity", self.floodOpacity?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.DropShadow: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Flood {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("flood-color", self.floodColor?.description)
            .field("flood-opacity", self.floodOpacity?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Flood: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.GaussianBlur {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("stdDeviation", self.stdDeviation?.description)
            .field("edgeMode", self.edgeMode?.rawValue)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.GaussianBlur: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Image {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Image: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Merge {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Merge: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.MergeNode {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
    }
}

extension W3C.SVG.`2`.Filters.MergeNode: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Morphology {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("operator", self.operator?.rawValue)
            .field("radius", self.radius?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Morphology: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Offset {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .attribute("dx", self.dx)
            .attribute("dy", self.dy)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Offset: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Tile {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("in", self.in?.description)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Tile: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.Turbulence {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("baseFrequency", self.baseFrequency?.description)
            .field("numOctaves", self.numOctaves.map { String($0) })
            .attribute("seed", self.seed)
            .field("stitchTiles", self.stitchTiles?.rawValue)
            .field("type", self.type?.rawValue)
            .field("result", self.result)
    }
}

extension W3C.SVG.`2`.Filters.Turbulence: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension W3C.SVG.`2`.Filters.TransferFunction {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("type", self.type?.rawValue)
            .field("tableValues", self.tableValues?.description)
            .attribute("slope", self.slope)
            .attribute("intercept", self.intercept)
            .attribute("amplitude", self.amplitude)
            .attribute("exponent", self.exponent)
            .attribute("offset", self.offset)
    }
}

extension W3C.SVG.`2`.Filters.TransferFunction: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
