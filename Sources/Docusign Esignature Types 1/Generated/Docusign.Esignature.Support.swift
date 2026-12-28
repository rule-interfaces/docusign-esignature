public import JSON

extension Docusign.Esignature {
    public static func origin(server: String = "www") -> String {
        var address = ""
        address.reserveCapacity(29 + server.utf8.count)
        address += "https://"
        address += server
        address += ".docusign.net/restapi"
        return address
    }
}

extension Docusign.Esignature {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Docusign.Esignature.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Docusign.Esignature.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Docusign.Esignature.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Docusign.Esignature.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Docusign.Esignature.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Docusign.Esignature.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
