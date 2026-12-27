import Amazon_DynamoDB
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.DynamoDB.Failure.Refusal Tests` {}

extension `Amazon.DynamoDB.Failure.Refusal Tests` {
    static func thrown(_ status: IETF.RFC.`9110`.Status, _ body: String, _ headers: [(String, String)] = []) async -> Amazon.DynamoDB.Failure? {
        let database = Amazon.DynamoDB.API(sending: { _ in
            var response = HTTP.Router.Response(status: status, headers: [], content: bytes(body))
            for (name, value) in headers { response.headers.append(HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value))) }
            return response
        })
        do throws(Amazon.DynamoDB.Failure) {
            _ = try await database.getItem(.init(tableName: "Music", key: [:]))
            return nil
        } catch {
            return error
        }
    }

    static let missing = "Requested resource not found"

    @Test(arguments: ["Message", "message"])
    func `a refusal holds Amazon's code, its message and the request's id`(member: String) async {
        let body = "{\"__type\":\"com.amazonaws.dynamodb.v20120810#ResourceNotFoundException\",\"\(member)\":\"\(Self.missing)\"}"

        #expect(
            await Self.thrown(.badRequest, body, [("x-amzn-RequestId", "c6104cbe")])
                == .refused(.badRequest, reason: .init(code: "ResourceNotFoundException", message: Self.missing, request: "c6104cbe"))
        )
    }

    @Test
    func `a failed condition gives the item that was there`() async {
        let body = "{\"__type\":\"ConditionalCheckFailedException\",\"Item\":{\"Artist\":{\"S\":\"Acme Band\"}}}"

        #expect(
            await Self.thrown(.badRequest, body)
                == .refused(.badRequest, reason: .init(code: "ConditionalCheckFailedException", item: ["Artist": .s("Acme Band")]))
        )
    }

    @Test
    func `a cancelled transaction gives each reason in order`() async {
        let body =
            "{\"__type\":\"TransactionCanceledException\",\"CancellationReasons\":[{\"Code\":\"None\"},"
            + "{\"Code\":\"ConditionalCheckFailed\",\"Message\":\"No.\"}]}"

        #expect(
            await Self.thrown(.badRequest, body)
                == .refused(
                    .badRequest,
                    reason: .init(
                        code: "TransactionCanceledException",
                        cancellations: [.init(code: "None"), .init(code: "ConditionalCheckFailed", message: "No.")]
                    )
                )
        )
    }

    @Test(arguments: ["ThrottlingReasons", "throttlingReasons"])
    func `a throttled call gives what was throttled`(member: String) async {
        let body = "{\"__type\":\"ThrottlingException\",\"\(member)\":[{\"reason\":\"TableReadKeyRangeThroughputExceeded\",\"resource\":\"arn\"}]}"

        #expect(
            await Self.thrown(.badRequest, body)
                == .refused(
                    .badRequest,
                    reason: .init(code: "ThrottlingException", throttles: [.init(reason: "TableReadKeyRangeThroughputExceeded", resource: "arn")])
                )
        )
    }

    @Test(arguments: ["", "<html>busy</html>", "busy"])
    func `a refusal that is not Amazon's document keeps its status alone`(body: String) async {
        #expect(await Self.thrown(.serviceUnavailable, body) == .refused(.serviceUnavailable, reason: nil))
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let refused = Amazon.DynamoDB.Failure.refused(
            .badRequest,
            reason: .init(
                code: "TransactionCanceledException",
                message: "No.",
                request: "c6104cbe",
                item: ["a": .n("1")],
                cancellations: [.init(code: "ConditionalCheckFailed", item: ["a": .bool(false)])],
                throttles: [.init(reason: "r", resource: "s")]
            )
        )
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try Amazon.DynamoDB.Failure.refusal.serialize(refused, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Amazon.DynamoDB.Failure.refusal.parse(&response) == refused)
    }
}
