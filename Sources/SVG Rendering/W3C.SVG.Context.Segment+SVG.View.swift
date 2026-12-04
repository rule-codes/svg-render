import Dictionary_Ordered
import Formatter
public import W3C_SVG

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
