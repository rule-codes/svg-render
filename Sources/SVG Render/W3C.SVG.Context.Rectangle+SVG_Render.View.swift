import Dictionary_Ordered
import Formatter
public import W3C_SVG

extension W3C.SVG.Context.Rectangle: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Element(tag: "rect") { SVG_Render.Empty() }
            .x(rectangle.x)
            .y(rectangle.y)
            .width(rectangle.width)
            .height(rectangle.height)
    }

    public func translated(by vector: W3C.SVG.`2`.SVGGeometry.Vector<2>) -> some SVG_Render.View {
        self.transform([.translate(x: vector.dx, y: vector.dy)])
    }

    public func scaled(by factor: Double) -> some SVG_Render.View {
        self.transform([.scale(x: factor)])
    }

    public func scaled(x: Double, y: Double) -> some SVG_Render.View {
        self.transform([.scale(x: x, y: y)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees) -> some SVG_Render.View {
        self.transform([.rotate(angle: angle)])
    }

    public func rotated(by angle: W3C.SVG.`2`.Degrees, around center: W3C.SVG.`2`.SVGGeometry.Point<2>) -> some SVG_Render.View {
        self.transform([.rotate(angle: angle, cx: center.x, cy: center.y)])
    }

    public func rx(_ value: W3C.SVG.`2`.SVGGeometry.Width) -> some SVG_Render.View {
        SVG_Render._Attributes(content: self, attributes: .init()).rx(value)
    }

    public func ry(_ value: W3C.SVG.`2`.SVGGeometry.Height) -> some SVG_Render.View {
        SVG_Render._Attributes(content: self, attributes: .init()).ry(value)
    }
}
