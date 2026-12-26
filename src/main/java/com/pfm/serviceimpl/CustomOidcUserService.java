
package com.pfm.serviceimpl;

import java.util.Optional;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.oauth2.client.oidc.userinfo.OidcUserService;
import org.springframework.security.oauth2.client.userinfo.OAuth2UserService;
import org.springframework.security.oauth2.client.oidc.userinfo.OidcUserRequest;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.security.oauth2.core.oidc.user.DefaultOidcUser;
import org.springframework.stereotype.Service;

import com.pfm.entity.User;
import com.pfm.repo.UserRepo;
import com.pfm.service.EmailService;

import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class CustomOidcUserService implements OAuth2UserService<OidcUserRequest, OidcUser> {

    private final UserRepo userRepo;
    private final EmailService emailService;

    private final OidcUserService delegate = new OidcUserService();

    @Override
    public OidcUser loadUser(OidcUserRequest userRequest) {

        OidcUser oidcUser = delegate.loadUser(userRequest);

        String email = oidcUser.getEmail();
        System.out.println("GOOGLE OIDC EMAIL = [" + email + "]");
        String name = oidcUser.getFullName();

        if (email == null || email.trim().isEmpty()) {
            throw new RuntimeException("Google account did not provide an email.");
        }

        email = email.trim().toLowerCase();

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

        return new DefaultOidcUser(
            java.util.Collections.singleton(
                new SimpleGrantedAuthority("ROLE_USER")
            ),
            oidcUser.getIdToken(),
            oidcUser.getUserInfo(),
            "email"
        );
    }
}
