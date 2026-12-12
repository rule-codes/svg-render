#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import SVG_Render
    import Testing

    extension Allocations {
        @Test
        func `an erased view keeps one closure, a number attribute one string`() {
            let view = SVG_Render.Empty()
            let length = 1.5
            Self.record("SVG_Render.Erased.init(_:)", expected: 1) {
                Benchmark.consume(SVG_Render.Erased(view))
            }
            Self.record("SVG_Render.View.attribute(_:_:)", expected: 1) {
                Benchmark.consume(view.attribute("pathLength", length))
            }
            Self.record("SVG_Render.View.pathLength(_:)", expected: 1) {
                Benchmark.consume(view.pathLength(length))
            }
            Self.record("SVG_Render.View.strokeMiterlimit(_:)", expected: 1) {
                Benchmark.consume(view.strokeMiterlimit(length))
            }
        }
    }
#endif
