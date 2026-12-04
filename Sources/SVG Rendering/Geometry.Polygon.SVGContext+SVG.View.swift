import Dictionary_Ordered
import Formatter
public import W3C_SVG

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
