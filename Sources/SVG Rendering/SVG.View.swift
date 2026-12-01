public import Byte
import Dictionary_Ordered
import Formatter
public import Renderer
public import SVG_Standard
import Space

public enum SVG {}

extension SVG {
    public protocol View {
        associatedtype Content: SVG.View
        @SVG.Builder var body: Content { get }

        static func _render<Buffer: RangeReplaceableCollection>(
            _ svg: Self,
            into buffer: inout Buffer,
            context: inout SVG.Context
        ) where Buffer.Element == Byte
    }
}

extension SVG.View where Content == Never {

    static var unrendered: Never {
        // swift-linter:disable:next fatal error outside tests
        // REASON: The only statement of a property of type Never, which the rule exempts since rule-codes/Issues#271; the linter CI runs predates that.
        fatalError("Content is Never and must not be accessed.")
    }
}

extension SVG.View where Content: SVG.View {
    @inlinable
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG.Context
    ) where Buffer.Element == Byte {
        Content._render(svg.body, into: &buffer, context: &context)
    }
}

extension SVG.View {
    public func attribute(_ name: String, _ value: String? = "") -> SVG._Attributes<Self> {
        var attrs = SVG.Context.Attributes()
        if let value {
            attrs.set(name, value)
        }
        return SVG._Attributes(content: self, attributes: attrs)
    }

    public func attribute(_ name: String, _ value: Double?) -> SVG._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }

    public func attribute<Tag>(
        _ name: String,
        _ value: Tagged<Tag, Double>?
    ) -> SVG._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }
}

extension CustomStringConvertible where Self: SVG.View {
    public var description: String {
        String(self)
    }
}

extension SVG.View {

    public func id(_ value: String) -> SVG._Attributes<Self> {
        attribute("id", value)
    }

    public func style(_ value: String) -> SVG._Attributes<Self> {
        attribute("style", value)
    }
}

extension SVG.View {

    public func x(_ value: W3C.SVG.`2`.X?) -> SVG._Attributes<Self> {
        attribute("x", value)
    }

    public func y(_ value: W3C.SVG.`2`.Y?) -> SVG._Attributes<Self> {
        attribute("y", value)
    }

    public func width(_ value: W3C.SVG.`2`.Width?) -> SVG._Attributes<Self> {
        attribute("width", value)
    }

    public func height(_ value: W3C.SVG.`2`.Height?) -> SVG._Attributes<Self> {
        attribute("height", value)
    }

    public func cx(_ value: W3C.SVG.`2`.X?) -> SVG._Attributes<Self> {
        attribute("cx", value)
    }

    public func cy(_ value: W3C.SVG.`2`.Y?) -> SVG._Attributes<Self> {
        attribute("cy", value)
    }

    public func r(_ value: W3C.SVG.`2`.Radius?) -> SVG._Attributes<Self> {
        attribute("r", value)
    }

    public func rx(_ value: W3C.SVG.`2`.Width?) -> SVG._Attributes<Self> {
        attribute("rx", value)
    }

    public func ry(_ value: W3C.SVG.`2`.Height?) -> SVG._Attributes<Self> {
        attribute("ry", value)
    }

    public func x1(_ value: W3C.SVG.`2`.X?) -> SVG._Attributes<Self> {
        attribute("x1", value)
    }

    public func y1(_ value: W3C.SVG.`2`.Y?) -> SVG._Attributes<Self> {
        attribute("y1", value)
    }

    public func x2(_ value: W3C.SVG.`2`.X?) -> SVG._Attributes<Self> {
        attribute("x2", value)
    }

    public func y2(_ value: W3C.SVG.`2`.Y?) -> SVG._Attributes<Self> {
        attribute("y2", value)
    }

    public func dx(_ value: W3C.SVG.`2`.Dx?) -> SVG._Attributes<Self> {
        attribute("dx", value)
    }

    public func dy(_ value: W3C.SVG.`2`.Dy?) -> SVG._Attributes<Self> {
        attribute("dy", value)
    }

    public func points(_ value: String?) -> SVG._Attributes<Self> {
        attribute("points", value)
    }

    public func d(_ value: String?) -> SVG._Attributes<Self> {
        attribute("d", value)
    }

    public func pathLength(_ value: Double?) -> SVG._Attributes<Self> {
        attribute("pathLength", value)
    }
}

extension SVG.View {

    public func viewBox(_ value: SVG_Standard.Types.ViewBox?) -> SVG._Attributes<Self> {
        attribute("viewBox", value?.description)
    }

    public func preserveAspectRatio(_ value: String?) -> SVG._Attributes<Self> {
        attribute("preserveAspectRatio", value)
    }

    public func xmlns(_ value: String) -> SVG._Attributes<Self> {
        attribute("xmlns", value)
    }
}

extension SVG.View {

    public func href(_ value: String?) -> SVG._Attributes<Self> {
        attribute("href", value)
    }

    public func xlinkHref(_ value: String?) -> SVG._Attributes<Self> {
        attribute("xlink:href", value)
    }

    public func target(_ value: String?) -> SVG._Attributes<Self> {
        attribute("target", value)
    }

    public func download(_ value: String?) -> SVG._Attributes<Self> {
        attribute("download", value)
    }

    public func rel(_ value: String?) -> SVG._Attributes<Self> {
        attribute("rel", value)
    }

    public func hreflang(_ value: String?) -> SVG._Attributes<Self> {
        attribute("hreflang", value)
    }

    public func type(_ value: String?) -> SVG._Attributes<Self> {
        attribute("type", value)
    }
}

extension SVG.View {

    public func refX(_ value: W3C.SVG.`2`.X?) -> SVG._Attributes<Self> {
        attribute("refX", value)
    }

    public func refY(_ value: W3C.SVG.`2`.Y?) -> SVG._Attributes<Self> {
        attribute("refY", value)
    }

    public func markerWidth(_ value: W3C.SVG.`2`.Width?) -> SVG._Attributes<Self> {
        attribute("markerWidth", value)
    }

    public func markerHeight(_ value: W3C.SVG.`2`.Height?) -> SVG._Attributes<Self> {
        attribute("markerHeight", value)
    }
}

extension SVG.View {

    public func textLength(_ value: SVG_Standard.Types.Length?) -> SVG._Attributes<Self> {
        attribute("textLength", value?.description)
    }

    public func lengthAdjust(_ value: SVG_Standard.Text.Text.LengthAdjust?) -> SVG._Attributes<Self> {
        attribute("lengthAdjust", value?.rawValue)
    }
}
