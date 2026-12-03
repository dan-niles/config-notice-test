import ballerina/http;

configurable string farewell = ?;
configurable string farewellKey = ?;
configurable int port = 9090;

service / on new http:Listener(port) {
    resource function get hello(@http:Header {name: "x-api-key"} string key) returns string|http:Unauthorized {
        if key != farewellKey {
            return http:UNAUTHORIZED;
        }
        return farewell;
    }
}
