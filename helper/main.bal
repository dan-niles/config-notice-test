import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /helper on httpDefaultListener {
    resource function post chat(@http:Payload string message) returns string|error {
        return helperAgent.run(message);
    }
}
