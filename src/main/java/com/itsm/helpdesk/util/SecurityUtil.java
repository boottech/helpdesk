package com.itsm.helpdesk.util;

import jakarta.servlet.http.HttpSession;
import java.security.SecureRandom;
import java.util.Base64;

public class SecurityUtil {
    public static String getOrCreateCsrfToken(HttpSession session) {
        String token = (String) session.getAttribute("CSRF_TOKEN");
        if (token == null) {
            byte[] bytes = new byte[24];
            new SecureRandom().nextBytes(bytes);
            token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
            session.setAttribute("CSRF_TOKEN", token);
        }
        return token;
    }

    public static boolean isValidCsrf(HttpSession session, String submittedToken) {
        if (session == null || submittedToken == null) return false;
        String expected = (String) session.getAttribute("CSRF_TOKEN");
        return expected != null && expected.equals(submittedToken);
    }
}
