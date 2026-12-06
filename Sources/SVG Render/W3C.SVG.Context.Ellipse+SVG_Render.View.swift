import Dictionary_Ordered
import Formatter
public import W3C_SVG

extension W3C.SVG.Context.Ellipse: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: "ellipse") { SVG_Render.Empty() }
            .cx(ellipse.center.x)
            .cy(ellipse.center.y)
            .rx(W3C.SVG.`2`.SVGGeometry.Width.quantized(ellipse.semiaxes.major.underlying))
            .ry(W3C.SVG.`2`.SVGGeometry.Height.quantized(ellipse.semiaxes.minor.underlying))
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
