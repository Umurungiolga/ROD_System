package com.rods.carcompany.security;

import com.rods.carcompany.config.RateLimitConfig;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;

@Component
public class RateLimitFilter extends OncePerRequestFilter {

    private final ConcurrentHashMap<String, RateLimitConfig.RateLimitInfo> rateLimitCache;
    
    // Rate limits: 100 requests per minute for general API, 10 per minute for auth endpoints
    private static final int GENERAL_RATE_LIMIT = 100;
    private static final int AUTH_RATE_LIMIT = 10;
    private static final long WINDOW_MS = 60_000; // 1 minute

    public RateLimitFilter(ConcurrentHashMap<String, RateLimitConfig.RateLimitInfo> rateLimitCache) {
        this.rateLimitCache = rateLimitCache;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {
        
        String path = request.getRequestURI();
        String clientId = getClientId(request);
        
        // Skip rate limiting for health checks
        if (path.startsWith("/api/health") || path.startsWith("/actuator")) {
            filterChain.doFilter(request, response);
            return;
        }
        
        // Determine rate limit based on endpoint
        int maxRequests = path.startsWith("/api/auth") ? AUTH_RATE_LIMIT : GENERAL_RATE_LIMIT;
        String cacheKey = clientId + ":" + path;
        
        RateLimitConfig.RateLimitInfo rateLimitInfo = rateLimitCache.computeIfAbsent(
            cacheKey,
            k -> new RateLimitConfig.RateLimitInfo(maxRequests, WINDOW_MS)
        );
        
        if (!rateLimitInfo.isAllowed()) {
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.setContentType("application/json");
            response.setHeader("X-RateLimit-Limit", String.valueOf(maxRequests));
            response.setHeader("X-RateLimit-Remaining", String.valueOf(rateLimitInfo.getRemaining()));
            response.setHeader("X-RateLimit-Reset", String.valueOf(rateLimitInfo.getResetTime()));
            response.getWriter().write("{\"error\":\"Rate limit exceeded. Please try again later.\"}");
            return;
        }
        
        // Add rate limit headers
        response.setHeader("X-RateLimit-Limit", String.valueOf(maxRequests));
        response.setHeader("X-RateLimit-Remaining", String.valueOf(rateLimitInfo.getRemaining()));
        response.setHeader("X-RateLimit-Reset", String.valueOf(rateLimitInfo.getResetTime()));
        
        filterChain.doFilter(request, response);
    }

    private String getClientId(HttpServletRequest request) {
        // Use IP address as client identifier
        String xForwardedFor = request.getHeader("X-Forwarded-For");
        if (xForwardedFor != null && !xForwardedFor.isEmpty()) {
            return xForwardedFor.split(",")[0].trim();
        }
        return request.getRemoteAddr();
    }
}

