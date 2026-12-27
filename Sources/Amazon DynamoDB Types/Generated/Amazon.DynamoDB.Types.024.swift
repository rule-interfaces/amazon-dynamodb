public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648

extension Amazon.DynamoDB {
    public enum AttributeValue: Hashable, Sendable, JSON.Coded {
        indirect case s(String)
        indirect case n(String)
        indirect case b(IETF.RFC.`4648`.Base64.Bytes)
        indirect case ss([String])
        indirect case ns([String])
        indirect case bs([IETF.RFC.`4648`.Base64.Bytes])
        indirect case m([String: Amazon.DynamoDB.AttributeValue])
        indirect case l([Amazon.DynamoDB.AttributeValue])
        indirect case null(Bool)
        indirect case bool(Bool)
        case other(JSON)
    }
}

extension Amazon.DynamoDB.AttributeValue {
    public static var coder: Amazon.DynamoDB.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.DynamoDB.has(json, ["S"]) { return .s(try String.coder.parse(json: json["S"])) }
                if Amazon.DynamoDB.has(json, ["N"]) { return .n(try String.coder.parse(json: json["N"])) }
                if Amazon.DynamoDB.has(json, ["B"]) { return .b(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json["B"])) }
                if Amazon.DynamoDB.has(json, ["SS"]) { return .ss(try JSON.Array(String.coder).parse(json: json["SS"])) }
                if Amazon.DynamoDB.has(json, ["NS"]) { return .ns(try JSON.Array(String.coder).parse(json: json["NS"])) }
                if Amazon.DynamoDB.has(json, ["BS"]) { return .bs(try JSON.Array(IETF.RFC.`4648`.Base64.Bytes.coder).parse(json: json["BS"])) }
                if Amazon.DynamoDB.has(json, ["M"]) { return .m(try JSON.Dictionary(Amazon.DynamoDB.AttributeValue.coder).parse(json: json["M"])) }
                if Amazon.DynamoDB.has(json, ["L"]) { return .l(try JSON.Array(Amazon.DynamoDB.AttributeValue.coder).parse(json: json["L"])) }
                if Amazon.DynamoDB.has(json, ["NULL"]) { return .null(try Bool.coder.parse(json: json["NULL"])) }
                if Amazon.DynamoDB.has(json, ["BOOL"]) { return .bool(try Bool.coder.parse(json: json["BOOL"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .s(let value): .object([("S", try String.coder.json(value))])
                case .n(let value): .object([("N", try String.coder.json(value))])
                case .b(let value): .object([("B", try IETF.RFC.`4648`.Base64.Bytes.coder.json(value))])
                case .ss(let value): .object([("SS", try JSON.Array(String.coder).json(value))])
                case .ns(let value): .object([("NS", try JSON.Array(String.coder).json(value))])
                case .bs(let value): .object([("BS", try JSON.Array(IETF.RFC.`4648`.Base64.Bytes.coder).json(value))])
                case .m(let value): .object([("M", try JSON.Dictionary(Amazon.DynamoDB.AttributeValue.coder).json(value))])
                case .l(let value): .object([("L", try JSON.Array(Amazon.DynamoDB.AttributeValue.coder).json(value))])
                case .null(let value): .object([("NULL", try Bool.coder.json(value))])
                case .bool(let value): .object([("BOOL", try Bool.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
