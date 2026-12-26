
package com.pfm.serviceimpl;

import java.util.Collections;
import java.util.Map;
import java.util.Optional;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.oauth2.client.userinfo.DefaultOAuth2UserService;
import org.springframework.security.oauth2.client.userinfo.OAuth2UserRequest;
import org.springframework.security.oauth2.core.user.DefaultOAuth2User;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Service;

import com.pfm.entity.User;
import com.pfm.repo.UserRepo;
import com.pfm.service.EmailService;

import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class CustomOAuth2UserService extends DefaultOAuth2UserService {

    private final UserRepo userRepo;
    private final EmailService emailService;

    @Override
    public OAuth2User loadUser(OAuth2UserRequest userRequest) {

        OAuth2User oauthUser = super.loadUser(userRequest);

        Map<String, Object> attributes = oauthUser.getAttributes();

        String email = (String) attributes.get("email");
        System.out.println("GOOGLE LOGIN EMAIL: " + email);
        String name = (String) attributes.get("name");

        if (email == null || email.trim().isEmpty()) {
            throw new RuntimeException("Google account did not provide an email address.");
        }

        email = email.trim();

        if (name == null || name.trim().isEmpty()) {
            name = email.split("@")[0];
        }

        Optional<User> existingUser = userRepo.findByEmail(email);

        if (existingUser.isEmpty()) {

            User user = new User();
            user.setEmail(email);
            user.setName(name);
            user.setPassword(null);

            userRepo.save(user);

            try {
                emailService.sendWelcomeMail(
                    email,
                    "Welcome to PFM Service",
                    name
                );
            } catch (MessagingException e) {
                e.printStackTrace();
            }
        }

        return new DefaultOAuth2User(
            Collections.singleton(
                new SimpleGrantedAuthority("ROLE_USER")
            ),
            attributes,
            "email"
        );
    }
}
