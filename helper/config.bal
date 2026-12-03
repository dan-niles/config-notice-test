import ballerina/os;

configurable string supportEmail = ?;
configurable string supportPhone = ?;
configurable string openaiKey = os:getEnv("OPENAI_API_KEY");
