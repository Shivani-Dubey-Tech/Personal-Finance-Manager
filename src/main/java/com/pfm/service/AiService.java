
package com.pfm.service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;

import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;
import reactor.core.scheduler.Schedulers;

@Service
public class AiService {

    @Value("${GEMINI_API_KEY}")
    private String apiKey;

    private final ObjectMapper mapper;
    private final HttpClient httpClient;

    public AiService(ObjectMapper mapper) {
        this.mapper = mapper;
        this.httpClient = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(20))
                .build();
    }

    public String ask(String prompt) {

        try {
            ObjectNode requestBody = mapper.createObjectNode();

            ObjectNode systemInstruction =
                    requestBody.putObject("systemInstruction");

            systemInstruction.putArray("parts")
                    .addObject()
                    .put("text",
                            "You are a Personal Finance Assistant. " +
                            "Currency is INR (₹). " +
                            "Answer strictly based on provided data. " +
                            "Give concise, actionable advice.");

            ObjectNode content = requestBody.putArray("contents")
                    .addObject();

            content.put("role", "user");

            content.putArray("parts")
                    .addObject()
                    .put("text", prompt);

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(
                        "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent"))
                    .timeout(Duration.ofSeconds(60))
                    .header("Content-Type", "application/json")
                    .header("x-goog-api-key", apiKey)
                    .POST(HttpRequest.BodyPublishers.ofString(
                            mapper.writeValueAsString(requestBody)))
                    .build();

            HttpResponse<String> response = httpClient.send(
                    request,
                    HttpResponse.BodyHandlers.ofString());

            if (response.statusCode() != 200) {
                throw new RuntimeException(
                        "Gemini API returned HTTP " + response.statusCode());
            }

            JsonNode result = mapper.readTree(response.body());

            JsonNode parts = result.path("candidates")
                    .path(0)
                    .path("content")
                    .path("parts");

            StringBuilder answer = new StringBuilder();

            for (JsonNode part : parts) {
                if (part.has("text")) {
                    answer.append(part.get("text").asText());
                }
            }

            if (answer.isEmpty()) {
                throw new RuntimeException("Gemini returned an empty response");
            }

            return answer.toString();

        } catch (Exception e) {
            throw new RuntimeException(
                    "AI service temporarily unavailable. Please try again.");
        }
    }

// Streaming-compatible endpoint
public Flux<String> askStream(String prompt) {
    return Mono.fromCallable(() -> ask(prompt))
            .subscribeOn(Schedulers.boundedElastic())
            .flux();
}
}
