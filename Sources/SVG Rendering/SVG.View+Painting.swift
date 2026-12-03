public import SVG_Standard

extension SVG.View {

    /// Fills the shape with a typed paint: none, a colour, or a paint server by its id.
    public func fill(_ paint: SVG_Standard.Painting.Paint) -> SVG._Attributes<Self> {
        attribute("fill", paint.description)
    }

    public func fillOpacity(_ opacity: SVG_Standard.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("fill-opacity", opacity.description)
    }

    public func fillRule(_ rule: SVG_Standard.Painting.FillRule) -> SVG._Attributes<Self> {
        attribute("fill-rule", rule.rawValue)
    }

    /// Strokes the outline with a typed paint.
    public func stroke(_ paint: SVG_Standard.Painting.Paint) -> SVG._Attributes<Self> {
        attribute("stroke", paint.description)
    }

    public func strokeWidth(_ width: SVG_Standard.Types.Length) -> SVG._Attributes<Self> {
        attribute("stroke-width", width.description)
    }

    public func strokeOpacity(_ opacity: SVG_Standard.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("stroke-opacity", opacity.description)
    }

    public func strokeLinecap(_ cap: SVG_Standard.Painting.Line.Cap) -> SVG._Attributes<Self> {
        attribute("stroke-linecap", cap.rawValue)
    }

    public func strokeLinejoin(_ join: SVG_Standard.Painting.Line.Join) -> SVG._Attributes<Self> {
        attribute("stroke-linejoin", join.rawValue)
    }

    public func strokeDasharray(_ dashes: SVG_Standard.Painting.Line.Dashes) -> SVG._Attributes<Self> {
        attribute("stroke-dasharray", dashes.description)
    }

    public func strokeDashoffset(_ offset: SVG_Standard.Types.Length) -> SVG._Attributes<Self> {
        attribute("stroke-dashoffset", offset.description)
    }

    /// The limit on a sharp miter join, as a ratio of the miter length to the stroke width.
    public func strokeMiterlimit(_ limit: Double) -> SVG._Attributes<Self> {
        attribute("stroke-miterlimit", limit)
    }

    public func vectorEffect(_ effect: SVG_Standard.Painting.VectorEffect) -> SVG._Attributes<Self> {
        attribute("vector-effect", effect.rawValue)
    }

    /// The order in which fill, stroke and markers are painted; `stroke` first keeps a halo under the fill.
    public func paintOrder(_ order: SVG_Standard.Painting.PaintOrder) -> SVG._Attributes<Self> {
        attribute("paint-order", order.description)
    }

    public func shapeRendering(_ rendering: SVG_Standard.Painting.ShapeRendering) -> SVG._Attributes<Self> {
        attribute("shape-rendering", rendering.rawValue)
    }

    public func textRendering(_ rendering: SVG_Standard.Painting.TextRendering) -> SVG._Attributes<Self> {
        attribute("text-rendering", rendering.rawValue)
    }

    public func imageRendering(_ rendering: SVG_Standard.Painting.ImageRendering) -> SVG._Attributes<Self> {
        attribute("image-rendering", rendering.rawValue)
    }

    /// The colour `currentColor` stands for in this element and its children.
    public func color(_ color: SVG_Standard.Types.Color) -> SVG._Attributes<Self> {
        attribute("color", color.description)
    }

    public func opacity(_ opacity: SVG_Standard.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("opacity", opacity.description)
    }

    /// Gives a gradient stop its colour.
    public func stopColor(_ color: SVG_Standard.Types.Color) -> SVG._Attributes<Self> {
        attribute("stop-color", color.description)
    }

    public func stopOpacity(_ opacity: SVG_Standard.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("stop-opacity", opacity.description)
    }

    /// Transforms the element by the functions of the list, in order.
    public func transform(_ list: SVG_Standard.Types.Transform.List) -> SVG._Attributes<Self> {
        attribute("transform", list.description)
    }
}

extension SVG.View {

    public func clipRule(_ rule: SVG_Standard.Painting.FillRule) -> SVG._Attributes<Self> {
        attribute("clip-rule", rule.rawValue)
    }

    /// Clips the element to the `clipPath` element with this id.
    public func clipPath(id: String) -> SVG._Attributes<Self> {
        attribute("clip-path", "url(#\(id))")
    }

    /// Masks the element with the `mask` element with this id.
    public func mask(id: String) -> SVG._Attributes<Self> {
        attribute("mask", "url(#\(id))")
    }

    /// Applies the `filter` element with this id.
    public func filter(id: String) -> SVG._Attributes<Self> {
        attribute("filter", "url(#\(id))")
    }

    /// Draws the `marker` element with this id at the first vertex.
    public func markerStart(id: String) -> SVG._Attributes<Self> {
        attribute("marker-start", "url(#\(id))")
    }

    /// Draws the `marker` element with this id at every vertex but the first and last.
    public func markerMid(id: String) -> SVG._Attributes<Self> {
        attribute("marker-mid", "url(#\(id))")
    }

    /// Draws the `marker` element with this id at the last vertex.
    public func markerEnd(id: String) -> SVG._Attributes<Self> {
        attribute("marker-end", "url(#\(id))")
    }
}

extension SVG.View {

    public func display(_ display: SVG_Standard.Rendering.Display) -> SVG._Attributes<Self> {
        attribute("display", display.rawValue)
    }

    public func visibility(_ visibility: SVG_Standard.Rendering.Visibility) -> SVG._Attributes<Self> {
        attribute("visibility", visibility.rawValue)
    }

    public func mixBlendMode(_ mode: SVG_Standard.Rendering.BlendMode) -> SVG._Attributes<Self> {
        attribute("mix-blend-mode", mode.rawValue)
    }

    public func isolation(_ isolation: SVG_Standard.Rendering.Isolation) -> SVG._Attributes<Self> {
        attribute("isolation", isolation.rawValue)
    }

    public func pointerEvents(_ events: SVG_Standard.Interactivity.PointerEvents) -> SVG._Attributes<Self> {
        attribute("pointer-events", events.rawValue)
    }

    public func cursor(_ cursor: SVG_Standard.Interactivity.Cursor) -> SVG._Attributes<Self> {
        attribute("cursor", cursor.rawValue)
    }
}

extension SVG.View {

    /// The colour of an `feFlood` or `feDropShadow`.
    public func floodColor(_ color: SVG_Standard.Types.Color) -> SVG._Attributes<Self> {
        attribute("flood-color", color.description)
    }

    public func floodOpacity(_ opacity: SVG_Standard.Types.Opacity) -> SVG._Attributes<Self> {
        attribute("flood-opacity", opacity.description)
    }

    /// The colour of the light of `feDiffuseLighting` and `feSpecularLighting`.
    public func lightingColor(_ color: SVG_Standard.Types.Color) -> SVG._Attributes<Self> {
        attribute("lighting-color", color.description)
    }
}

extension SVG.View {

    public func fontFamily(_ families: SVG_Standard.Text.Font.Family.List) -> SVG._Attributes<Self> {
        attribute("font-family", families.description)
    }

    public func fontSize(_ size: SVG_Standard.Text.Font.Size) -> SVG._Attributes<Self> {
        attribute("font-size", size.description)
    }

    public func fontWeight(_ weight: SVG_Standard.Text.Font.Weight) -> SVG._Attributes<Self> {
        attribute("font-weight", weight.description)
    }

    public func fontStyle(_ style: SVG_Standard.Text.Font.Style) -> SVG._Attributes<Self> {
        attribute("font-style", style.rawValue)
    }

    public func fontVariant(_ variant: SVG_Standard.Text.Font.Variant) -> SVG._Attributes<Self> {
        attribute("font-variant", variant.rawValue)
    }

    public func letterSpacing(_ spacing: SVG_Standard.Text.Spacing) -> SVG._Attributes<Self> {
        attribute("letter-spacing", spacing.description)
    }

    public func wordSpacing(_ spacing: SVG_Standard.Text.Spacing) -> SVG._Attributes<Self> {
        attribute("word-spacing", spacing.description)
    }

    public func textDecoration(_ decoration: SVG_Standard.Text.Decoration) -> SVG._Attributes<Self> {
        attribute("text-decoration", decoration.description)
    }

    public func textAnchor(_ anchor: SVG_Standard.Text.Anchor) -> SVG._Attributes<Self> {
        attribute("text-anchor", anchor.rawValue)
    }

    public func dominantBaseline(_ baseline: SVG_Standard.Text.Baseline) -> SVG._Attributes<Self> {
        attribute("dominant-baseline", baseline.rawValue)
    }
}

extension SVG.View {
    /// Sets the class attribute from typed names, so a drawing and the stylesheet that styles it read one source.
    public func `class`<Name: RawRepresentable>(
        _ names: Name...
    ) -> SVG._Attributes<Self> where Name.RawValue == String {
        attribute("class", names.map(\.rawValue).joined(separator: " "))
    }

    /// Sets the class attribute from plain names.
    public func `class`(_ names: String...) -> SVG._Attributes<Self> {
        attribute("class", names.joined(separator: " "))
    }
}
