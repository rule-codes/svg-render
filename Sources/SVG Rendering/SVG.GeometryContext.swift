import Dictionary_Ordered
import Formatter
public import SVG_Standard

extension Geometry.Ball.SVGContext: SVG.View
where Scalar == Double, Space == W3C.SVG.Space, N == 2 {
    public var body: some SVG.View {
        SVG.Element(tag: "circle") { SVG.Empty() }
            .cx(circle.cx)
            .cy(circle.cy)
            .r(circle.r)
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func scaled(x: Double, y: Double) -> some SVG.View {
        self.transform([.scale(x: x, y: y)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees, around center: W3C.SVG.`2`.Point) -> some SVG.View {
        self.transform([.rotate(angle: angle, cx: center.x, cy: center.y)])
    }
}

extension Geometry.Orthotope.SVGContext: SVG.View
where Scalar == Double, Space == W3C.SVG.Space, N == 2 {
    public var body: some SVG.View {
        SVG.Element(tag: "rect") { SVG.Empty() }
            .x(rectangle.x)
            .y(rectangle.y)
            .width(rectangle.width)
            .height(rectangle.height)
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func scaled(x: Double, y: Double) -> some SVG.View {
        self.transform([.scale(x: x, y: y)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees, around center: W3C.SVG.`2`.Point) -> some SVG.View {
        self.transform([.rotate(angle: angle, cx: center.x, cy: center.y)])
    }

    public func rx(_ value: W3C.SVG.`2`.Width) -> some SVG.View {
        SVG._Attributes(content: self, attributes: .init()).rx(value)
    }

    public func ry(_ value: W3C.SVG.`2`.Height) -> some SVG.View {
        SVG._Attributes(content: self, attributes: .init()).ry(value)
    }
}

extension Geometry.Ellipse.SVGContext: SVG.View
where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG.View {
        SVG.Element(tag: "ellipse") { SVG.Empty() }
            .cx(ellipse.center.x)
            .cy(ellipse.center.y)
            .rx(W3C.SVG.`2`.Width(ellipse.semiMajor.underlying))
            .ry(W3C.SVG.`2`.Height(ellipse.semiMinor.underlying))
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }
}

extension W3C.SVG.Context.Segment: SVG.View {
    public var body: some SVG.View {
        let el = element
        return SVG.Element(tag: "line") { SVG.Empty() }
            .x1(el.x1)
            .y1(el.y1)
            .x2(el.x2)
            .y2(el.y2)
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }
}

extension Geometry.Polygon.SVGContext: SVG.View
where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG.View {
        let el = element
        return SVG.Element(tag: "polygon") { SVG.Empty() }
            .points(el.points)
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }
}

extension Geometry.Path.SVGContext: SVG.View
where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG.View {
        let el = element
        return SVG.Element(tag: "path") { SVG.Empty() }
            .d(el.d)
    }

    public func translated(by vector: W3C.SVG.`2`.Vector) -> some SVG.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG.View {
        self.transform([.scale(x: factor)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG.View {
        self.transform([.rotate(angle: angle)])
    }
}
