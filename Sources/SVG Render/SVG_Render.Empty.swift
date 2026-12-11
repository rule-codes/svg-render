public import Byte

extension SVG_Render {
    @frozen public struct Empty: SVG_Render.View {

        public init() {}
    }
}

extension SVG_Render.Empty {

    public static func _render<Buffer: RangeReplaceableCollection>(
        _ svg: Self,
        into buffer: inout Buffer,
        context: inout SVG_Render.Context
    ) where Buffer.Element == Byte {

    }

    public typealias Content = Never

    public var body: Never { Self.unrendered }
}
