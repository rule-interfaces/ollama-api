public import Ollama_Types

extension Ollama {
    public struct Error: Swift.Error, Hashable {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
