public import Amazon_DynamoDB

extension Amazon.DynamoDB.API {
    public enum Laws {}
}

extension Amazon.DynamoDB.API.Laws {
    public static func reads(_ call: Amazon.DynamoDB.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.DynamoDB.API.router)
    }
}
