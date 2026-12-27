import Amazon_DynamoDB
import Amazon_DynamoDB_Test_Support
import Testing

@Suite struct `Amazon.DynamoDB.API.Laws Tests` {}

extension `Amazon.DynamoDB.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.DynamoDB.API.Request.GetItem(tableName: "Music", key: ["Artist": .s("Acme Band")])
        let call: Amazon.DynamoDB.API.Call = .getItem(request)
        let sent = try Amazon.DynamoDB.API.router.request(for: call).content
        let database = Amazon.DynamoDB.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"Item\":{\"Year\":{\"N\":\"1999\"}}}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.DynamoDB.API.Laws.reads(call))
        #expect(try await database.getItem(request).item == ["Year": .n("1999")])
    }
}
