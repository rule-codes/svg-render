import Dictionary_Ordered
import Formatter
public import W3C_SVG

extension W3C.SVG.Context.Segment: SVG_Render.View {
    public var body: some SVG_Render.View {
        let el = element
        return SVG_Render.Element(tag: "line") { SVG_Render.Empty() }
            .x1(el.x1)
            .y1(el.y1)
            .x2(el.x2)
            .y2(el.y2)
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
