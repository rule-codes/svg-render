import Dictionary_Ordered
import Formatter
public import W3C_SVG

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
