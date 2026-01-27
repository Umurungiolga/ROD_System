package com.rods.carcompany.config;

import com.rods.carcompany.security.RateLimitFilter;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

@Configuration
public class RateLimitConfig {

    @Bean
    public ConcurrentHashMap<String, RateLimitInfo> rateLimitCache() {
        return new ConcurrentHashMap<>();
    }

    @Bean
    public RateLimitFilter rateLimitFilter(ConcurrentHashMap<String, RateLimitInfo> rateLimitCache) {
        return new RateLimitFilter(rateLimitCache);
    }

    public static class RateLimitInfo {
        private final AtomicInteger requestCount = new AtomicInteger(0);
        private long resetTime;
        private final int maxRequests;
        private final long windowMillis;

        public RateLimitInfo(int maxRequests, long windowMillis) {
            this.maxRequests = maxRequests;
            this.windowMillis = windowMillis;
            this.resetTime = System.currentTimeMillis() + windowMillis;
        }

        public boolean isAllowed() {
            long now = System.currentTimeMillis();
            
            // Reset if window expired
            if (now > resetTime) {
                requestCount.set(0);
                resetTime = now + windowMillis;
            }
            
            // Check if limit exceeded
            if (requestCount.get() >= maxRequests) {
                return false;
            }
            
            // Increment and allow
            requestCount.incrementAndGet();
            return true;
        }

        public int getRemaining() {
            return Math.max(0, maxRequests - requestCount.get());
        }

        public long getResetTime() {
            return resetTime;
        }
    }
}

