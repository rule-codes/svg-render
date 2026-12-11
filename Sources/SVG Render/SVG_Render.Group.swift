import Renderer
import Renderer_Document

extension SVG_Render {
    @frozen public struct Group<Content: SVG_Render.View>: SVG_Render.View {
        let content: Content

        public init(@Renderer.Document.Builder _ content: () -> Content) {
            self.content = content()
        }
    }
}

extension SVG_Render.Group {
    public var body: some SVG_Render.View {
        content
    }
}
