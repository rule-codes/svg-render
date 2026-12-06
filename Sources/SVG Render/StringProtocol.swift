import Byte

extension StringProtocol {

    public init(
        _ svg: some SVG_Render.View,
        configuration: SVG_Render.Context.Configuration? = nil
    ) {
        let bytes = ContiguousArray<Byte>(svg, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}

extension StringProtocol {

    @inlinable
    public init<T: SVG_Render.View>(
        _ view: T,
        configuration: SVG_Render.Context.Configuration? = nil
    ) async {
        let bytes = await [Byte](view, configuration: configuration)
        self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
    }
}
