public import Path

public struct File: Hashable, Sendable {

    public let path: Self.Path

    public init(_ path: Self.Path) {
        self.path = path
    }
}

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

extension File {

    public typealias Path = Path::Path
}
