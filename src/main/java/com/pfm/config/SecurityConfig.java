package com.pfm.config;

import jakarta.servlet.DispatcherType;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.security.web.SecurityFilterChain;

import com.pfm.entity.User;
import com.pfm.repo.UserRepo;
import com.pfm.serviceimpl.CustomOidcUserService;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private CustomOidcUserService customOidcUserService;

    @Bean
    public PasswordEncoder getEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public SecurityFilterChain getFilterChain(HttpSecurity http) throws Exception {

        http
            .csrf(c -> c.disable())

            .headers(h -> h
                .frameOptions(f -> f.sameOrigin())
            )

            .authorizeHttpRequests(req -> req

                .dispatcherTypeMatchers(
                    DispatcherType.FORWARD,
                    DispatcherType.ERROR
                ).permitAll()

                .requestMatchers(
                    "/register",
                    "/login",
                    "/forgot-password",
                    "/send-otp",
                    "/verify-otp",
                    "/reset-password",
                    "/ai/**",
                    "/oauth2/**",
                    "/login/oauth2/**"
                ).permitAll()

                .requestMatchers("/WEB-INF/**").permitAll()

                .anyRequest().authenticated()
            )

            .formLogin(l -> l
                .loginPage("/login")
                .loginProcessingUrl("/login")
                .defaultSuccessUrl("/dashboard")
                .successHandler((request, response, authentication) -> {

                    String email = authentication.getName();

                    User user = userRepo.findByEmail(email).orElse(null);

                    if (user == null) {
                        response.sendRedirect("/login?error=User%20not%20found");
                        return;
                    }

                    request.getSession().setAttribute("userId", user.getId());
                    request.getSession().setAttribute("userName", user.getName());

                    response.sendRedirect("/dashboard");
                })
                .failureUrl("/login?error=Invalid%20Credentials")
            )

            .oauth2Login(oauth -> oauth
                .loginPage("/login")
                .userInfoEndpoint(userInfo ->
                    userInfo.oidcUserService(customOidcUserService)
                )
                .successHandler((request, response, authentication) -> {

                    OidcUser googleUser = (OidcUser) authentication.getPrincipal();

                    String email = googleUser.getEmail();

                    if (email == null || email.trim().isEmpty()) {
                        response.sendRedirect("/login?error=Google%20email%20not%20available");
                        return;
                    }

                    email = email.trim().toLowerCase();

                    User user = userRepo.findByEmail(email).orElse(null);

                    if (user == null) {
                        response.sendRedirect("/login?error=User%20not%20found");
                        return;
                    }

                    request.getSession().setAttribute("userId", user.getId());
                    request.getSession().setAttribute("userName", user.getName());

                    response.sendRedirect("/dashboard");
                })
            )

            .logout(l -> l.logoutUrl("/logout"));

        return http.build();
    }
}
