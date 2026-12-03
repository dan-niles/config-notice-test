import ballerina/os;

configurable string supportEmail = ?;
configurable string openaiKey = os:getEnv("OPENAI_API_KEY");
