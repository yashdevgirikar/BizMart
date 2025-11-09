package com.infinitio.wholesale.config;


import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.core.io.ResourceLoader;
import org.springframework.http.*;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestTemplate;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

@Configuration
public class FirebaseConfig {
    private static final String SCOPES = "https://www.googleapis.com/auth/firebase.remoteconfig";
    private static final String SHIPROCKET_LOGIN_URL = "https://apiv2.shiprocket.in/v1/external/auth/login";
    private final Logger logger = LoggerFactory.getLogger(FirebaseConfig.class);

    @Autowired
    private ResourceLoader resourceLoader;




//    @Bean
//    public CollectionReference transactionsCollection(Firestore firestore) {
//        return firestore.collection("transactions");
//    }

//    public Map<String, Object> getRemoteConfig() throws Exception {
//        String accessToken = getAccessToken();
//        RestTemplate restTemplate = new RestTemplate();
//        String url = "https://firebaseremoteconfig.googleapis.com/v1/projects/ecommerce-66881/remoteConfig";
//        HttpHeaders headers = new HttpHeaders();
//        headers.setBearerAuth(accessToken);
//        headers.set("Accept", "application/json");
//        HttpEntity<String> entity = new HttpEntity<>(headers);
//        ResponseEntity<Map> response = restTemplate.exchange(url, HttpMethod.GET, entity, Map.class);
//        logger.info("remote config response {} :", response);
//        return response.getBody();
//    }

//    public String getAccessToken() throws IOException {
//        Resource resource = resourceLoader.getResource("classpath:ecommerce-66881-firebase-adminsdk-iq1hx-f16e065d5c.json");
//
//        GoogleCredentials credentials = GoogleCredentials.fromStream(resource.getInputStream())
//                .createScoped(SCOPES);
//        credentials.refreshIfExpired();
//        return credentials.getAccessToken().getTokenValue();
//    }

//    public String getEmail() throws Exception {
//        Map<String, Object> config = getRemoteConfig();
//        Map<String, Object> parameters = (Map<String, Object>) config.get("parameters");
//        Map<String, Object> shipRocketEmailMap = (Map<String, Object>) parameters.get("ship_rocket_email");
//        Map<String, Object> defaultValueMap = (Map<String, Object>) shipRocketEmailMap.get("defaultValue");
//        String shipRocketEmail = (String) defaultValueMap.get("value");
////        logger.info("email {} : ", shipRocketEmail);
//        return shipRocketEmail;
//    }

//    public String getPassword() throws Exception {
//        Map<String, Object> config = getRemoteConfig();
//        Map<String, Object> parameters = (Map<String, Object>) config.get("parameters");
//        Map<String, Object> shipRocketPasswordMap = (Map<String, Object>) parameters.get("ship_rocket_password");
//        Map<String, Object> defaultValueMap = (Map<String, Object>) shipRocketPasswordMap.get("defaultValue");
//        String shipRocketPassword = (String) defaultValueMap.get("value");
////        logger.info("password {} : ", shipRocketPassword);
//        return shipRocketPassword;
//    }


    public String createTokenWithEmailAndPassword(String email, String pass) {
        // Prepare the request body
        Map<String, String> requestBody = new HashMap<>();
        requestBody.put("email", email);
        requestBody.put("password", pass);

        // Set headers
        HttpHeaders headers = new HttpHeaders();
        headers.set("Content-Type", "application/json");

        // Create the request entity (body + headers)
        HttpEntity<Map<String, String>> request = new HttpEntity<>(requestBody, headers);

        RestTemplate restTemplate = new RestTemplate();
        try {
            // Send the POST request
            ResponseEntity<Map> response = restTemplate.exchange(
                    SHIPROCKET_LOGIN_URL,
                    HttpMethod.POST,
                    request,
                    Map.class
            );
            logger.info("Token response {} :", response);

            // Check if response is OK (200)
            if (response.getStatusCode() == HttpStatus.OK) {
                Map<String, Object> responseBody = response.getBody();
                if (responseBody != null && responseBody.containsKey("token")) {
                    // Return the token from the response
                    return (String) responseBody.get("token");
                } else {
                    throw new RuntimeException("Token not found in the response.");
                }
            } else {
                throw new RuntimeException("Failed to authenticate. Status code: " + response.getStatusCode());
            }
        } catch (HttpClientErrorException e) {
            // Handle client errors (e.g., invalid credentials)
            throw new RuntimeException("Error during authentication: " + e.getMessage());
        } catch (Exception e) {
            // Handle general errors
            throw new RuntimeException("An unexpected error occurred: " + e.getMessage());
        }
    }

}

