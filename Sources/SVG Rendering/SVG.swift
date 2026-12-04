public import Renderer
public import Renderer_Document

public enum SVG {}

extension SVG {
    public typealias Builder = Renderer.Document.Builder
}

extension SVG {
    /// The text a W3C SVG keyword is written as in an attribute.
    static func spelling<Keyword: RawRepresentable>(of keyword: Keyword) -> String where Keyword.RawValue == String {
        // swift-linter:disable:next raw value access
        // REASON: a W3C SVG keyword's raw value is its spelling in SVG, the text the attribute holds; w3c-svg gives the keyword no typed spelling.
        keyword.rawValue
    }
}
