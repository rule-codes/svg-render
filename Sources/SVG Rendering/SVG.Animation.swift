import Dictionary_Ordered
import RFC_3987
public import SVG_Standard

extension SVG_Standard::SVG_Standard.Animation.Animate {

    /// The animation holding `content`, such as a `title` or `desc`.
    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension SVG_Standard::SVG_Standard.Animation.Animate: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Animation.Set {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .field("to", self.to)
            .href(self.href?.value)
            .timing(self.timing)
    }
}

extension SVG_Standard::SVG_Standard.Animation.Set: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Animation.AnimateMotion {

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

extension SVG_Standard::SVG_Standard.Animation.AnimateMotion: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Animation.AnimateTransform {

    public func callAsFunction<Content: SVG.View>(
        @SVG.Builder _ content: () -> Content = { SVG.Empty() }
    ) -> some SVG.View {
        SVG.Element(tag: Self.tagName) { content() }
            .field("attributeName", self.attributeName)
            .field("type", self.type?.rawValue)
            .href(self.href?.value)
            .timing(self.timing)
            .values(self.values)
    }
}

extension SVG_Standard::SVG_Standard.Animation.AnimateTransform: SVG.View {
    public var body: some SVG.View {
        self { SVG.Empty() }
    }
}

extension SVG_Standard::SVG_Standard.Animation.MPath: SVG.View {
    public var body: some SVG.View {
        SVG.Element(tag: Self.tagName) { SVG.Empty() }
            .href(self.href?.value)
    }
}

extension SVG.View {

    /// Writes the timing attributes of an animation element as one attribute layer, in a fixed order.
    func timing(_ timing: SVG_Standard.Animation.Timing) -> SVG._Attributes<Self> {
        var attributes = SVG.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("begin", timing.begin)
        set("dur", timing.dur?.description)
        set("end", timing.end)
        set("min", timing.min?.description)
        set("max", timing.max?.description)
        set("restart", timing.restart?.rawValue)
        set("repeatCount", timing.repeatCount?.description)
        set("repeatDur", timing.repeatDur?.description)
        set("fill", timing.fill?.rawValue)
        return SVG._Attributes(content: self, attributes: attributes)
    }

    /// Writes the value and addition attributes of an animation element as one attribute layer.
    func values(_ values: SVG_Standard.Animation.Values) -> SVG._Attributes<Self> {
        var attributes = SVG.Context.Attributes()
        func set(_ name: String, _ value: String?) {
            if let value { attributes.set(name, value) }
        }
        set("calcMode", values.calcMode?.rawValue)
        set("values", values.values)
        set("keyTimes", values.keyTimes?.description)
        set("keySplines", values.keySplines?.description)
        set("from", values.from)
        set("to", values.to)
        set("by", values.by)
        set("additive", values.additive?.rawValue)
        set("accumulate", values.accumulate?.rawValue)
        return SVG._Attributes(content: self, attributes: attributes)
    }
}
