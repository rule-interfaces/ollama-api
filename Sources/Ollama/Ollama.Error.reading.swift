import Byte
import JSON
import Ollama_Types

extension Ollama.Error {
    package static func reading(_ json: JSON) -> Self? {
        let error = json["error"]
        guard !error.isNull, let message = text(error.isObject ? error["message"] : error) else { return nil }
        return Self(message: message)
    }

    private static func text(_ json: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }

    var written: [Byte] {
        get throws(JSON.Error) {
            try JSON.coder.serialize(JSON(["error": .string(message)]))
        }
    }
}
