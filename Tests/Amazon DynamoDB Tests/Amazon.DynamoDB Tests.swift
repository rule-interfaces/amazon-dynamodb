#if HTTPClient
    import Amazon_DynamoDB
    import Amazon_DynamoDB_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.DynamoDB Tests` {}

    extension `Amazon.DynamoDB Tests` {
        static func asked(region: String) async throws -> (HTTP.Router.Request, Amazon.DynamoDB.GetItemOutput) {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"Item\":{\"Artist\":{\"S\":\"Acme Band\"}}}"))
            }
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let client = Amazon.DynamoDB.client(credential: credential, region: region, now: { 1_440_938_160 }, over: network)
            let database = Amazon.DynamoDB.API(over: client)

            let item = try await database.getItem(.init(tableName: "Music", key: ["Artist": .s("Acme Band")]))
            return (try #require(asked.withLock { $0.first }), item)
        }

        @Test
        func `a call goes to its region's address, signed for that region and for DynamoDB`() async throws {
            let (request, item) = try await Self.asked(region: "eu-west-1")

            #expect(request.method == .post)
            #expect(request.target.reference == "https://dynamodb.eu-west-1.amazonaws.com/")
            #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.0")
            #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "DynamoDB_20120810.GetItem")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/dynamodb/aws4_request, "))
            #expect(text(request.content) == "{\"TableName\":\"Music\",\"Key\":{\"Artist\":{\"S\":\"Acme Band\"}}}")
            #expect(item == .init(item: ["Artist": .s("Acme Band")]))
        }

        @Test
        func `the region local is the one on this machine, signed for us-east-1`() async throws {
            let (request, _) = try await Self.asked(region: "local")

            #expect(request.target.reference == "http://localhost:8000/")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/us-east-1/dynamodb/aws4_request, "))
        }
    }
#endif
