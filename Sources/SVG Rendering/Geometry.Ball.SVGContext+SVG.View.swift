import Dictionary_Ordered
import Formatter
public import W3C_SVG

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
