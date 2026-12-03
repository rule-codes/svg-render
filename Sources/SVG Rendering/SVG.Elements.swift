import Dictionary_Ordered
import Formatter
import RFC_3987
public import SVG_Standard

extension SVG_Standard::SVG_Standard.Shapes.Circle {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .cx(self.cx)
            .cy(self.cy)
            .r(self.r)
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Rectangle {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Ellipse {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .cx(self.cx)
            .cy(self.cy)
            .rx(self.rx)
            .ry(self.ry)
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Line {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .x1(self.x1)
            .y1(self.y1)
            .x2(self.x2)
            .y2(self.y2)
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Polygon {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .points(self.points)
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Polyline {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .points(self.points)
    }
}

extension SVG_Standard::SVG_Standard.Paths.Path {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .d(self.d)
            .field("fill-rule", self.fillRule?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Document.SVG {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Document.Group {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
    }
}

extension SVG_Standard::SVG_Standard.Document.Defs {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
    }
}

extension SVG_Standard::SVG_Standard.Document.Symbol {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Document.Use {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .href(self.href?.value)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
    }
}

extension SVG_Standard::SVG_Standard.Text.Text {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
            }
            content()
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension SVG_Standard::SVG_Standard.Text.TSpan {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
            }
            content()
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension SVG_Standard::SVG_Standard.Paint.LinearGradient {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits?.rawValue)
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Paint.RadialGradient {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("cx", self.cx?.description)
            .field("cy", self.cy?.description)
            .field("r", self.r?.description)
            .field("fx", self.fx?.description)
            .field("fy", self.fy?.description)
            .field("fr", self.fr?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits?.rawValue)
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Paint.Stop {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}

extension SVG_Standard::SVG_Standard.Paint.Pattern {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits?.rawValue)
            .field("patternContentUnits", self.patternContentUnits?.rawValue)
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Painting.ClipPath {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Painting.Mask {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .field("maskUnits", self.maskUnits?.rawValue)
            .field("maskContentUnits", self.maskContentUnits?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Painting.Marker {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("id", self.id)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .markerWidth(self.markerWidth)
            .markerHeight(self.markerHeight)
            .field("orient", self.orient)
            .field("markerUnits", self.markerUnits?.rawValue)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Embedded.Image {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Embedded.ForeignObject {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
    }
}

extension SVG_Standard::SVG_Standard.Scripting.Switch {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
    }
}

extension Geometry.Ball: SVG.View where Scalar == Double, Space == W3C.SVG.Space, N == 2 {
    public var body: some SVG.View {
        svg
    }
}

extension Geometry.Orthotope: SVG.View where Scalar == Double, Space == W3C.SVG.Space, N == 2 {
    public var body: some SVG.View {
        svg
    }
}

extension Geometry.Ellipse: SVG.View where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG.View {
        svg
    }
}

extension Geometry.Polygon: SVG.View where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG.View {
        svg
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Line: SVG.View {
    public var body: some SVG.View {
        svg
    }
}

extension SVG_Standard::SVG_Standard.Shapes.Polyline: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .points(self.points)
    }
}

extension SVG_Standard::SVG_Standard.Paths.Path: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .d(self.d)
            .field("fill-rule", self.fillRule?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Document.SVG: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("x", self.x?.description)
            .field("y", self.y?.description)
            .field("width", self.width?.description)
            .field("height", self.height?.description)
            .viewBox(self.viewBox)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Document.Group: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
    }
}

extension SVG_Standard::SVG_Standard.Document.Defs: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Document.Symbol: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Document.Use: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .href(self.href?.value)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
    }
}

extension SVG_Standard::SVG_Standard.Text.Text: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
            }
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension SVG_Standard::SVG_Standard.Text.TSpan: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) {
            if let textContent = self.content {
                SVG.Text(textContent)
            }
        }
        .x(self.x)
        .y(self.y)
        .dx(self.dx)
        .dy(self.dy)
        .field("rotate", self.rotate?.description)
        .textLength(self.textLength)
        .lengthAdjust(self.lengthAdjust)
    }
}

extension SVG_Standard::SVG_Standard.Paint.LinearGradient: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("x1", self.x1?.description)
            .field("y1", self.y1?.description)
            .field("x2", self.x2?.description)
            .field("y2", self.y2?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits?.rawValue)
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Paint.RadialGradient: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("cx", self.cx?.description)
            .field("cy", self.cy?.description)
            .field("r", self.r?.description)
            .field("fx", self.fx?.description)
            .field("fy", self.fy?.description)
            .field("fr", self.fr?.description)
            .href(self.href?.value)
            .field("gradientUnits", self.gradientUnits?.rawValue)
            .field("gradientTransform", self.gradientTransform?.description)
            .field("spreadMethod", self.spreadMethod?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Paint.Stop: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("offset", self.offset?.description)
            .field("stop-color", self.stopColor?.description)
            .field("stop-opacity", self.stopOpacity?.description)
    }
}

extension SVG_Standard::SVG_Standard.Paint.Pattern: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .viewBox(self.viewBox)
            .href(self.href?.value)
            .field("patternUnits", self.patternUnits?.rawValue)
            .field("patternContentUnits", self.patternContentUnits?.rawValue)
            .field("patternTransform", self.patternTransform?.description)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Painting.ClipPath: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .field("clipPathUnits", self.clipPathUnits?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Painting.Mask: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .field("maskUnits", self.maskUnits?.rawValue)
            .field("maskContentUnits", self.maskContentUnits?.rawValue)
    }
}

extension SVG_Standard::SVG_Standard.Painting.Marker: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .field("id", self.id)
            .viewBox(self.viewBox)
            .refX(self.refX)
            .refY(self.refY)
            .markerWidth(self.markerWidth)
            .markerHeight(self.markerHeight)
            .field("orient", self.orient)
            .field("markerUnits", self.markerUnits?.rawValue)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Embedded.Image: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
            .href(self.href?.value)
            .preserveAspectRatio(self.preserveAspectRatio)
    }
}

extension SVG_Standard::SVG_Standard.Embedded.ForeignObject: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .x(self.x)
            .y(self.y)
            .width(self.width)
            .height(self.height)
    }
}

extension SVG_Standard::SVG_Standard.Scripting.Switch: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
    }
}

extension SVG.View {
    /// Writes an element's own typed field as one more attribute layer, in the
    /// same order as the public modifiers, so the attribute order does not depend
    /// on whether a field went through a modifier.
    func field(_ name: String, _ value: String?) -> SVG._Attributes<Self> {
        attribute(name, value)
    }
}
