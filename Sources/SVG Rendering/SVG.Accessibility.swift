public import SVG_Standard

extension SVG.View {

    /// What the element is to assistive technology, such as `.graphicsDocument` for a chart
    /// or `.img` for an icon that is described as a whole.
    public func role(_ role: SVG_Standard.Accessibility.Role) -> SVG._Attributes<Self> {
        attribute("role", role.rawValue)
    }

    /// The name assistive technology reads for the element (`aria-label`).
    public func ariaLabel(_ label: String) -> SVG._Attributes<Self> {
        attribute("aria-label", label)
    }

    /// The elements, by id, whose text names this one (`aria-labelledby`).
    public func ariaLabelledBy(_ ids: String...) -> SVG._Attributes<Self> {
        attribute("aria-labelledby", ids.joined(separator: " "))
    }

    /// The elements, by id, whose text describes this one (`aria-describedby`).
    public func ariaDescribedBy(_ ids: String...) -> SVG._Attributes<Self> {
        attribute("aria-describedby", ids.joined(separator: " "))
    }

    public func ariaDescription(_ description: String) -> SVG._Attributes<Self> {
        attribute("aria-description", description)
    }

    /// What kind of thing the element is, in words, when its role says too little (`aria-roledescription`).
    public func ariaRoleDescription(_ description: String) -> SVG._Attributes<Self> {
        attribute("aria-roledescription", description)
    }

    /// Hides the element and its children from assistive technology (`aria-hidden`).
    public func ariaHidden(_ hidden: Bool = true) -> SVG._Attributes<Self> {
        attribute("aria-hidden", hidden ? "true" : "false")
    }

    /// Any other ARIA property, by its name without `aria-`.
    public func aria(_ property: String, _ value: String) -> SVG._Attributes<Self> {
        attribute("aria-" + property, value)
    }

    /// The language of the element's text, as a BCP 47 language tag such as `nl` or `en-GB`.
    public func lang(_ tag: String) -> SVG._Attributes<Self> {
        attribute("lang", tag)
    }

    /// Whether and in what order the element takes keyboard focus: 0 in document order, -1 never by Tab.
    public func tabindex(_ index: Int) -> SVG._Attributes<Self> {
        attribute("tabindex", String(index))
    }
}
