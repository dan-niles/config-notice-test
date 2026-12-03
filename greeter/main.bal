import ballerina/http;

configurable string greeting = ?;
configurable string apiKey = ?;
configurable int port = 9090;

service / on new http:Listener(port) {
    resource function get hello(@http:Header {name: "x-api-key"} string key) returns string|http:Unauthorized {
        if key != apiKey {
            return http:UNAUTHORIZED;
        }
        return greeting;
    }
}
