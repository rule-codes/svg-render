import Dictionary_Ordered
import IETF_RFC_3987
public import W3C_SVG

extension W3C.SVG.`2`.Animation.Motion {

    /// The motion holding `content`, such as the `mpath` it follows.
    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("path", self.path)
            .field("keyPoints", self.keyPoints?.description)
            .field("rotate", self.rotate?.description)
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension W3C.SVG.`2`.Animation.Motion: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}
