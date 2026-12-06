extension SVG_Render {
    /// Whether an element takes keyboard focus, and when: the value of its `tabindex`.
    public enum Focus: Sendable, Equatable {
        /// The element takes focus by Tab, in document order (`0`).
        case sequential
        /// The element takes focus only from a script or a click, never by Tab (`-1`).
        case programmatic
    }
}

extension SVG_Render.Focus {
    var index: String {
        switch self {
        case .sequential: "0"
        case .programmatic: "-1"
        }
    }
}
