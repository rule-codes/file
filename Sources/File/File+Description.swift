import Path

extension File: CustomStringConvertible {
    public var description: Swift.String {
        Swift.String(path)
    }
}

extension File: CustomDebugStringConvertible {
    public var debugDescription: Swift.String {
        "File(\(Swift.String(path).debugDescription))"
    }
}
