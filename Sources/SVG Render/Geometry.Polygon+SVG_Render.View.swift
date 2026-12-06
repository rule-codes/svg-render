import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
public import W3C_SVG

extension Geometry.Polygon: SVG_Render.View where Scalar == Double, Space == W3C.SVG.Space {
    public var body: some SVG_Render.View {
        svg
    }
}
