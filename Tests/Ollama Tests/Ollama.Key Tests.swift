import Ollama
import Testing

@Suite struct `Ollama.Key Tests` {}

extension `Ollama.Key Tests` {
    @Test
    func `a key's description does not give its text away`() {
        #expect(Ollama.Key("secret").description == "Ollama.Key(hidden)")
    }
}
