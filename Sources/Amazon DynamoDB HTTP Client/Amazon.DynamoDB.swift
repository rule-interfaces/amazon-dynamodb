#if HTTPClient
    public import Amazon_DynamoDB
    public import Amazon_Signature
    import Amazon_Signature_HTTP_Client
    public import HTTP_Client
    import IETF_RFC_3986

    extension Amazon.DynamoDB {
        public static var service: String { "dynamodb" }

        public static func client(
            credential: Amazon.Signature.Credential,
            region: String,
            now: @escaping @Sendable () -> Int,
            over client: HTTP.Client
        ) -> HTTP.Client {
            let local = region == "local"
            let signing = local ? "us-east-1" : region
            let address = local ? "http://localhost:8000" : Amazon.DynamoDB.origin(region: region)
            return
                client
                .signed(by: credential, region: signing, service: service, now: now)
                .origin(IETF.RFC.`3986`.URI(unchecked: address))
        }
    }
#endif
