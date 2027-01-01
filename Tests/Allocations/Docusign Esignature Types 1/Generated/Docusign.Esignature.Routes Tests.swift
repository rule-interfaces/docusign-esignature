#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Docusign_Esignature_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Docusign.Esignature.Indirect.init(_:)", expected: 1) { Benchmark.consume(Docusign.Esignature.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Docusign.Esignature.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Docusign.Esignature.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Docusign.Esignature.Indirect<Swift.Int64>.coder
                let value = Docusign.Esignature.Indirect<Swift.Int64>(1)
                var buffer = Docusign.Esignature.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Docusign.Esignature.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
