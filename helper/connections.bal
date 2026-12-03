import ballerinax/ai.openai;

final openai:ModelProvider openaiModelprovider = check new (openaiKey, "gpt-4o-mini");
