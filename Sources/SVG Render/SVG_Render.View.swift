public import Byte
import Dictionary_Ordered
import Formatter
import IETF_RFC_3987
import Renderer
import Renderer_Document
import Space
public import W3C_SVG

extension SVG_Render {
    public protocol View {
        associatedtype Content: SVG_Render.View
        @Renderer.Document.Builder var body: Content { get }

        static func _render<Buffer: RangeReplaceableCollection>(
            _ svg: Self,
            into buffer: inout Buffer,
            context: inout SVG_Render.Context
        ) where Buffer.Element == Byte
    }
}

extension SVG_Render.View where Content == Never {

    static var unrendered: Never {
        fatalError("Content is Never and must not be accessed.")
    }
}

extension SVG_Render.View where Content: SVG_Render.View {
    @inlinable
    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {
        Content._render(svg.body, into: &buffer, context: &context)
    }
}

extension SVG_Render.View {
    public func attribute(_ name: String, _ value: String? = "") -> SVG_Render._Attributes<Self> {
        var attrs = SVG_Render.Context.Attributes()
        if let value {
            attrs.set(name, value)
        }
        return SVG_Render._Attributes(content: self, attributes: attrs)
    }

    public func attribute(_ name: String, _ value: Double?) -> SVG_Render._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }

    public func attribute<Tag>(
        _ name: String,
        _ value: Tagged<Tag, Double>?
    ) -> SVG_Render._Attributes<Self> {
        attribute(name, value?.formatted(Formatter.Number()))
    }
}

extension CustomStringConvertible where Self: SVG_Render.View {
    public var description: String {
        String(self)
    }
}

extension SVG_Render.View {

    public func id(_ value: String) -> SVG_Render._Attributes<Self> {
        attribute("id", value)
    }

    public func style(_ value: String) -> SVG_Render._Attributes<Self> {
        attribute("style", value)
    }
}

extension SVG_Render.View {

    public func x(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG_Render._Attributes<Self> {
        attribute("x", value)
    }

    public func y(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG_Render._Attributes<Self> {
        attribute("y", value)
    }

    public func width(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG_Render._Attributes<Self> {
        attribute("width", value)
    }

    public func height(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG_Render._Attributes<Self> {
        attribute("height", value)
    }

    public func cx(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG_Render._Attributes<Self> {
        attribute("cx", value)
    }

    public func cy(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG_Render._Attributes<Self> {
        attribute("cy", value)
    }

    public func r(_ value: W3C.SVG.`2`.SVGGeometry.Radius?) -> SVG_Render._Attributes<Self> {
        attribute("r", value)
    }

    public func rx(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG_Render._Attributes<Self> {
        attribute("rx", value)
    }

    public func ry(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG_Render._Attributes<Self> {
        attribute("ry", value)
    }

    public func x1(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG_Render._Attributes<Self> {
        attribute("x1", value)
    }

    public func y1(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG_Render._Attributes<Self> {
        attribute("y1", value)
    }

    public func x2(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG_Render._Attributes<Self> {
        attribute("x2", value)
    }

    public func y2(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG_Render._Attributes<Self> {
        attribute("y2", value)
    }

    public func dx(_ value: W3C.SVG.`2`.SVGGeometry.Dx?) -> SVG_Render._Attributes<Self> {
        attribute("dx", value)
    }

    public func dy(_ value: W3C.SVG.`2`.SVGGeometry.Dy?) -> SVG_Render._Attributes<Self> {
        attribute("dy", value)
    }

    public func points(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("points", value)
    }

    public func d(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("d", value)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `pathLength`.
    public func pathLength(_ value: Double?) -> SVG_Render._Attributes<Self> {
        attribute("pathLength", value)
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `viewBox`.
    public func viewBox(_ value: W3C.SVG.`2`.Types.View.Box?) -> SVG_Render._Attributes<Self> {
        attribute("viewBox", value?.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `preserveAspectRatio`.
    public func preserveAspectRatio(_ value: W3C.SVG.`2`.Types.Fit?) -> SVG_Render._Attributes<Self> {
        attribute("preserveAspectRatio", value?.description)
    }

    public func xmlns(_ value: String) -> SVG_Render._Attributes<Self> {
        attribute("xmlns", value)
    }
}

extension SVG_Render.View {

    public func href(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("href", value)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the XLink attribute `xlink:href`.
    public func xlinkHref(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("xlink:href", value)
    }

    public func target(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("target", value)
    }

    public func download(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("download", value)
    }

    public func rel(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("rel", value)
    }

    public func hreflang(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("hreflang", value)
    }

    public func type(_ value: String?) -> SVG_Render._Attributes<Self> {
        attribute("type", value)
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `refX`.
    public func refX(_ value: W3C.SVG.`2`.SVGGeometry.X?) -> SVG_Render._Attributes<Self> {
        attribute("refX", value)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `refY`.
    public func refY(_ value: W3C.SVG.`2`.SVGGeometry.Y?) -> SVG_Render._Attributes<Self> {
        attribute("refY", value)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `markerWidth`.
    public func markerWidth(_ value: W3C.SVG.`2`.SVGGeometry.Width?) -> SVG_Render._Attributes<Self> {
        attribute("markerWidth", value)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `markerHeight`.
    public func markerHeight(_ value: W3C.SVG.`2`.SVGGeometry.Height?) -> SVG_Render._Attributes<Self> {
        attribute("markerHeight", value)
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `textLength`.
    public func textLength(_ value: W3C.SVG.`2`.Types.Length?) -> SVG_Render._Attributes<Self> {
        attribute("textLength", value?.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `lengthAdjust`.
    public func lengthAdjust(_ value: W3C.SVG.`2`.Text.Text.LengthAdjust?) -> SVG_Render._Attributes<Self> {
        attribute("lengthAdjust", value.map(SVG_Render.spelling(of:)))
    }
}

extension SVG_Render.View {
    /// Writes an element's own typed field as one more attribute layer, in the
    /// same order as the public modifiers, so the attribute order does not depend
    /// on whether a field went through a modifier.
    func field(_ name: String, _ value: String?) -> SVG_Render._Attributes<Self> {
        attribute(name, value)
    }
}

extension SVG_Render.View {

    /// Writes the timing attributes of an animation element as one attribute layer, in a fixed order.
    func timing(_ timing: W3C.SVG.`2`.Animation.Timing) -> SVG_Render._Attributes<Self> {
        var attributes = SVG_Render.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("begin", timing.begin)
        set("dur", timing.dur?.description)
        set("end", timing.end)
        set("min", timing.min?.description)
        set("max", timing.max?.description)
        set("restart", timing.restart.map(SVG_Render.spelling(of:)))
        set("repeatCount", timing.repeatCount?.description)
        set("repeatDur", timing.repeatDur?.description)
        set("fill", timing.fill.map(SVG_Render.spelling(of:)))
        return SVG_Render._Attributes(content: self, attributes: attributes)
    }

    /// Writes the value and addition attributes of an animation element as one attribute layer.
    func values(_ values: W3C.SVG.`2`.Animation.Values) -> SVG_Render._Attributes<Self> {
        var attributes = SVG_Render.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("calcMode", values.calcMode.map(SVG_Render.spelling(of:)))
        set("values", values.values)
        set("keyTimes", values.keyTimes?.description)
        set("keySplines", values.keySplines?.description)
        set("from", values.from)
        set("to", values.to)
        set("by", values.by)
        set("additive", values.additive.map(SVG_Render.spelling(of:)))
        set("accumulate", values.accumulate.map(SVG_Render.spelling(of:)))
        return SVG_Render._Attributes(content: self, attributes: attributes)
    }
}

extension SVG_Render.View {

    /// What the element is to assistive technology, such as `.graphicsDocument` for a chart
    /// or `.img` for an icon that is described as a whole.
    public func role(_ role: W3C.SVG.`2`.Accessibility.Role) -> SVG_Render._Attributes<Self> {
        attribute("role", SVG_Render.spelling(of: role))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-label`.
    /// The name assistive technology reads for the element (`aria-label`).
    public func ariaLabel(_ label: String) -> SVG_Render._Attributes<Self> {
        attribute("aria-label", label)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-labelledby`.
    /// The elements, by id, whose text names this one (`aria-labelledby`).
    public func ariaLabelledBy(_ ids: String...) -> SVG_Render._Attributes<Self> {
        attribute("aria-labelledby", ids.joined(separator: " "))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-describedby`.
    /// The elements, by id, whose text describes this one (`aria-describedby`).
    public func ariaDescribedBy(_ ids: String...) -> SVG_Render._Attributes<Self> {
        attribute("aria-describedby", ids.joined(separator: " "))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-description`.
    public func ariaDescription(_ description: String) -> SVG_Render._Attributes<Self> {
        attribute("aria-description", description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-roledescription`.
    /// What kind of thing the element is, in words, when its role says too little (`aria-roledescription`).
    public func ariaRoleDescription(_ description: String) -> SVG_Render._Attributes<Self> {
        attribute("aria-roledescription", description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the WAI-ARIA attribute `aria-hidden`.
    /// Hides the element and its children from assistive technology (`aria-hidden="true"`).
    public func ariaHidden() -> SVG_Render._Attributes<Self> {
        attribute("aria-hidden", "true")
    }

    /// Any other ARIA property, by its name without `aria-`.
    public func aria(_ property: String, _ value: String) -> SVG_Render._Attributes<Self> {
        attribute("aria-" + property, value)
    }

    /// The language of the element's text, as a BCP 47 language tag such as `nl` or `en-GB`.
    public func lang(_ tag: String) -> SVG_Render._Attributes<Self> {
        attribute("lang", tag)
    }

    /// Whether the element takes keyboard focus, and when (`tabindex`).
    public func tabindex(_ focus: SVG_Render.Focus) -> SVG_Render._Attributes<Self> {
        attribute("tabindex", focus.index)
    }
}

extension SVG_Render.View {

    /// Fills the shape with a typed paint: none, a colour, or a paint server by its id.
    public func fill(_ paint: W3C.SVG.`2`.Painting.Paint) -> SVG_Render._Attributes<Self> {
        attribute("fill", paint.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `fill-opacity`.
    public func fillOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG_Render._Attributes<Self> {
        attribute("fill-opacity", opacity.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `fill-rule`.
    public func fillRule(_ rule: W3C.SVG.`2`.Painting.FillRule) -> SVG_Render._Attributes<Self> {
        attribute("fill-rule", SVG_Render.spelling(of: rule))
    }

    /// Strokes the outline with a typed paint.
    public func stroke(_ paint: W3C.SVG.`2`.Painting.Paint) -> SVG_Render._Attributes<Self> {
        attribute("stroke", paint.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-width`.
    public func strokeWidth(_ width: W3C.SVG.`2`.Types.Length) -> SVG_Render._Attributes<Self> {
        attribute("stroke-width", width.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-opacity`.
    public func strokeOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG_Render._Attributes<Self> {
        attribute("stroke-opacity", opacity.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-linecap`.
    public func strokeLinecap(_ cap: W3C.SVG.`2`.Painting.Line.Cap) -> SVG_Render._Attributes<Self> {
        attribute("stroke-linecap", SVG_Render.spelling(of: cap))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-linejoin`.
    public func strokeLinejoin(_ join: W3C.SVG.`2`.Painting.Line.Join) -> SVG_Render._Attributes<Self> {
        attribute("stroke-linejoin", SVG_Render.spelling(of: join))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-dasharray`.
    public func strokeDasharray(_ dashes: W3C.SVG.`2`.Painting.Line.Dashes) -> SVG_Render._Attributes<Self> {
        attribute("stroke-dasharray", dashes.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-dashoffset`.
    public func strokeDashoffset(_ offset: W3C.SVG.`2`.Types.Length) -> SVG_Render._Attributes<Self> {
        attribute("stroke-dashoffset", offset.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stroke-miterlimit`.
    /// The limit on a sharp miter join, as a ratio of the miter length to the stroke width.
    public func strokeMiterlimit(_ limit: Double) -> SVG_Render._Attributes<Self> {
        attribute("stroke-miterlimit", limit)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `vector-effect`.
    public func vectorEffect(_ effect: W3C.SVG.`2`.Painting.VectorEffect) -> SVG_Render._Attributes<Self> {
        attribute("vector-effect", SVG_Render.spelling(of: effect))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `paint-order`.
    /// The order in which fill, stroke and markers are painted; `stroke` first keeps a halo under the fill.
    public func paintOrder(_ order: W3C.SVG.`2`.Painting.Order) -> SVG_Render._Attributes<Self> {
        attribute("paint-order", order.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `shape-rendering`.
    public func shapeRendering(_ rendering: W3C.SVG.`2`.Painting.ShapeRendering) -> SVG_Render._Attributes<Self> {
        attribute("shape-rendering", SVG_Render.spelling(of: rendering))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `text-rendering`.
    public func textRendering(_ rendering: W3C.SVG.`2`.Painting.TextRendering) -> SVG_Render._Attributes<Self> {
        attribute("text-rendering", SVG_Render.spelling(of: rendering))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `image-rendering`.
    public func imageRendering(_ rendering: W3C.SVG.`2`.Painting.ImageRendering) -> SVG_Render._Attributes<Self> {
        attribute("image-rendering", SVG_Render.spelling(of: rendering))
    }

    /// The colour `currentColor` stands for in this element and its children.
    public func color(_ color: W3C.SVG.`2`.Types.Color) -> SVG_Render._Attributes<Self> {
        attribute("color", color.description)
    }

    public func opacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG_Render._Attributes<Self> {
        attribute("opacity", opacity.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stop-color`.
    /// Gives a gradient stop its colour.
    public func stopColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG_Render._Attributes<Self> {
        attribute("stop-color", color.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `stop-opacity`.
    public func stopOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG_Render._Attributes<Self> {
        attribute("stop-opacity", opacity.description)
    }

    /// Transforms the element by the functions of the list, in order.
    public func transform(_ list: W3C.SVG.`2`.Types.Transform.List) -> SVG_Render._Attributes<Self> {
        attribute("transform", list.description)
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `clip-rule`.
    public func clipRule(_ rule: W3C.SVG.`2`.Painting.FillRule) -> SVG_Render._Attributes<Self> {
        attribute("clip-rule", SVG_Render.spelling(of: rule))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `clip-path`.
    /// Clips the element to the `clipPath` element with this id.
    public func clipPath(id: String) -> SVG_Render._Attributes<Self> {
        attribute("clip-path", "url(#\(id))")
    }

    /// Masks the element with the `mask` element with this id.
    public func mask(id: String) -> SVG_Render._Attributes<Self> {
        attribute("mask", "url(#\(id))")
    }

    /// Applies the `filter` element with this id.
    public func filter(id: String) -> SVG_Render._Attributes<Self> {
        attribute("filter", "url(#\(id))")
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `marker-start`.
    /// Draws the `marker` element with this id at the first vertex.
    public func markerStart(id: String) -> SVG_Render._Attributes<Self> {
        attribute("marker-start", "url(#\(id))")
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `marker-mid`.
    /// Draws the `marker` element with this id at every vertex but the first and last.
    public func markerMid(id: String) -> SVG_Render._Attributes<Self> {
        attribute("marker-mid", "url(#\(id))")
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `marker-end`.
    /// Draws the `marker` element with this id at the last vertex.
    public func markerEnd(id: String) -> SVG_Render._Attributes<Self> {
        attribute("marker-end", "url(#\(id))")
    }
}

extension SVG_Render.View {

    public func display(_ display: W3C.SVG.`2`.Rendering.Display) -> SVG_Render._Attributes<Self> {
        attribute("display", SVG_Render.spelling(of: display))
    }

    public func visibility(_ visibility: W3C.SVG.`2`.Rendering.Visibility) -> SVG_Render._Attributes<Self> {
        attribute("visibility", SVG_Render.spelling(of: visibility))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `mix-blend-mode`.
    public func mixBlendMode(_ mode: W3C.SVG.`2`.Rendering.BlendMode) -> SVG_Render._Attributes<Self> {
        attribute("mix-blend-mode", SVG_Render.spelling(of: mode))
    }

    public func isolation(_ isolation: W3C.SVG.`2`.Rendering.Isolation) -> SVG_Render._Attributes<Self> {
        attribute("isolation", SVG_Render.spelling(of: isolation))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `pointer-events`.
    public func pointerEvents(_ events: W3C.SVG.`2`.Interactivity.PointerEvents) -> SVG_Render._Attributes<Self> {
        attribute("pointer-events", SVG_Render.spelling(of: events))
    }

    public func cursor(_ cursor: W3C.SVG.`2`.Interactivity.Cursor) -> SVG_Render._Attributes<Self> {
        attribute("cursor", SVG_Render.spelling(of: cursor))
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `flood-color`.
    /// The colour of an `feFlood` or `feDropShadow`.
    public func floodColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG_Render._Attributes<Self> {
        attribute("flood-color", color.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `flood-opacity`.
    public func floodOpacity(_ opacity: W3C.SVG.`2`.Types.Opacity) -> SVG_Render._Attributes<Self> {
        attribute("flood-opacity", opacity.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `lighting-color`.
    /// The colour of the light of `feDiffuseLighting` and `feSpecularLighting`.
    public func lightingColor(_ color: W3C.SVG.`2`.Types.Color) -> SVG_Render._Attributes<Self> {
        attribute("lighting-color", color.description)
    }
}

extension SVG_Render.View {

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `font-family`.
    public func fontFamily(_ families: W3C.SVG.`2`.Text.Font.Family.List) -> SVG_Render._Attributes<Self> {
        attribute("font-family", families.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `font-size`.
    public func fontSize(_ size: W3C.SVG.`2`.Text.Font.Size) -> SVG_Render._Attributes<Self> {
        attribute("font-size", size.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `font-weight`.
    public func fontWeight(_ weight: W3C.SVG.`2`.Text.Font.Weight) -> SVG_Render._Attributes<Self> {
        attribute("font-weight", weight.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `font-style`.
    public func fontStyle(_ style: W3C.SVG.`2`.Text.Font.Style) -> SVG_Render._Attributes<Self> {
        attribute("font-style", SVG_Render.spelling(of: style))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `font-variant`.
    public func fontVariant(_ variant: W3C.SVG.`2`.Text.Font.Variant) -> SVG_Render._Attributes<Self> {
        attribute("font-variant", SVG_Render.spelling(of: variant))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `letter-spacing`.
    public func letterSpacing(_ spacing: W3C.SVG.`2`.Text.Spacing) -> SVG_Render._Attributes<Self> {
        attribute("letter-spacing", spacing.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `word-spacing`.
    public func wordSpacing(_ spacing: W3C.SVG.`2`.Text.Spacing) -> SVG_Render._Attributes<Self> {
        attribute("word-spacing", spacing.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `text-decoration`.
    public func textDecoration(_ decoration: W3C.SVG.`2`.Text.Decoration) -> SVG_Render._Attributes<Self> {
        attribute("text-decoration", decoration.description)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `text-anchor`.
    public func textAnchor(_ anchor: W3C.SVG.`2`.Text.Anchor) -> SVG_Render._Attributes<Self> {
        attribute("text-anchor", SVG_Render.spelling(of: anchor))
    }

    // swift-linter:disable:next compound identifier
    // REASON: the name spells the SVG 2 attribute `dominant-baseline`.
    public func dominantBaseline(_ baseline: W3C.SVG.`2`.Text.Baseline) -> SVG_Render._Attributes<Self> {
        attribute("dominant-baseline", SVG_Render.spelling(of: baseline))
    }
}

extension SVG_Render.View {
    /// Sets the class attribute from typed names, so a drawing and the stylesheet that styles it read one source.
    public func `class`<Name: RawRepresentable>(
        _ names: Name...
    ) -> SVG_Render._Attributes<Self> where Name.RawValue == String {
        var value = ""
        for (index, name) in names.enumerated() {
            if index > 0 { value.append(" ") }
            value.append(name.rawValue)
        }
        return attribute("class", value)
    }

    /// Sets the class attribute from plain names.
    public func `class`(_ names: String...) -> SVG_Render._Attributes<Self> {
        attribute("class", names.joined(separator: " "))
    }
}
