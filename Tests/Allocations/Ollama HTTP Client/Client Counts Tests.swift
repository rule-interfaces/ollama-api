#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Ollama
    import Ollama_HTTP_Client
    import Testing

    extension Allocations {
        static let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .malformed }

        @Test
        func `a client holds its key field and the step before the one it wraps`() throws {
            let key = try Ollama.Key("key")
            Self.record("Ollama.client(base:key:over:)", expected: 5) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Ollama.client(key: key, over: Self.network))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
