import Amazon_DynamoDB
import Amazon_DynamoDB_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Amazon.DynamoDB.API Tests` {}

extension `Amazon.DynamoDB.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of these bytes, none across an await; no atomic holds them.
        let sent = Mutex<[Byte]>([])
        var reply: [UInt8] = []
        if let output = example.output { try JSON.coder.serialize(output, into: &reply) }
        let answered = reply.map(Byte.init(bitPattern:))
        let database = Amazon.DynamoDB.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request.content ?? [] }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        var input: [UInt8] = []
        try JSON.coder.serialize(example.input, into: &input)
        var asked = try Amazon.DynamoDB.API.router.request(for: .describeLimits(.init()))
        let target = HTTP.Field.Name(unchecked: "X-Amz-Target")
        asked.headers.remove(target)
        asked.headers.append(HTTP.Field(name: target, value: .init(unchecked: "DynamoDB_20120810.\(example.operation)")))
        asked.content = input.map(Byte.init(bitPattern:))

        let answer = await HTTP.answer(asked, with: database)

        #expect(try Example.members(sent.withLock { $0 }) == Example.flat(example.input).sorted())
        #expect(answer.status == (example.output == Optional<JSON>.none ? .noContent : .ok))
        if let output = example.output { #expect(try Example.members(answer.content) == Example.flat(output).sorted()) }
    }

    @Test
    func `the model gives examples of thirteen operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 15)
        #expect(Set(examples.map(\.operation)).count == 13)
    }

    @Test
    func `a call is a POST to the root that names its operation`() throws {
        let call = Amazon.DynamoDB.API.Call.getItem(.init(tableName: "Music", key: ["Artist": .s("Acme Band")]))
        let request = try Amazon.DynamoDB.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/")
        #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.0")
        #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "DynamoDB_20120810.GetItem")
        #expect(
            try Example.members(request.content) == [
                ".Key.Artist.S=\"Acme Band\"", ".Key.Artist{}", ".Key{}", ".TableName=\"Music\"", "{}",
            ]
        )
        #expect(try Amazon.DynamoDB.API.Laws.reads(call))
    }

    @Test
    func `a value that holds values is written and read at every depth`() throws {
        let item: [String: Amazon.DynamoDB.AttributeValue] = [
            "map": .m(["list": .l([.n("1"), .m(["flag": .bool(true), "none": .null(true)]), .ss(["a"]), .ns(["2"])])]),
            "bytes": .b(.init(bytes: bytes("fo"))),
            "many": .bs([.init(bytes: bytes("fo"))]),
        ]
        let call = Amazon.DynamoDB.API.Call.putItem(.init(tableName: "Music", item: item))
        let request = try Amazon.DynamoDB.API.router.request(for: call)

        #expect(try Example.members(request.content).contains(".Item.bytes.B=\"Zm8=\""))
        #expect(try Example.members(request.content).contains(".Item.map.M.list.L[1].M.flag.BOOL=true"))
        #expect(try Amazon.DynamoDB.API.Laws.reads(call))
    }

    @Test
    func `a kind of value that is not known is kept as sent`() async throws {
        let database = Amazon.DynamoDB.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"Item\":{\"a\":{\"NEW\":1}}}"))
        })

        let reply = try await database.getItem(.init(tableName: "Music", key: ["a": .s("b")]))

        let kept = bytes("{\"NEW\":1}")
        #expect(reply.item?["a"] == .other(try JSON.coder.parse(kept.span)))
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.DynamoDB.origin(region: "eu-west-1") == "https://dynamodb.eu-west-1.amazonaws.com")
        #expect(Amazon.DynamoDB.dualStackOrigin(region: "eu-west-1") == "https://dynamodb.eu-west-1.api.aws")
        #expect(Amazon.DynamoDB.fipsOrigin(region: "us-east-1") == "https://dynamodb-fips.us-east-1.amazonaws.com")
        #expect(Amazon.DynamoDB.fipsDualStackOrigin(region: "us-east-1") == "https://dynamodb-fips.us-east-1.api.aws")
    }
}
