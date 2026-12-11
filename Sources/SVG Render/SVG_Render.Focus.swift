extension SVG_Render {
    @frozen public enum Focus: Sendable, Equatable {
        case sequential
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
