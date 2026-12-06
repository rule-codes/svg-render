import Dictionary_Ordered
import Formatter
public import W3C_SVG

extension W3C.SVG.Context.Polygon: SVG_Render.View {
    public var body: some SVG_Render.View {
        let el = element
        return SVG_Render.Element(tag: "polygon") { SVG_Render.Empty() }
            .points(el.points)
    }

    public func translated(by vector: W3C.SVG.`2`.SVGGeometry.Vector<2>) -> some SVG_Render.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG_Render.View {
        self.transform([.scale(x: factor)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG_Render.View {
        self.transform([.rotate(angle: angle)])
    }
}
