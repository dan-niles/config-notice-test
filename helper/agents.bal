import ballerina/ai;

final ai:Agent helperAgent = check new (
    systemPrompt = {role: "Support Assistant", instructions: string `Answer questions. Refer anything else to ${supportEmail} or ${supportPhone}.`}, model = openaiModelprovider, tools = []
);
