#!/bin/sh
# Start stunnel in background
stunnel /etc/stunnel/stunnel.conf &
sleep 3
# Check if stunnel started successfully
netstat -ln | grep -E "(8443|8444)" || echo "Warning: stunnel may not have started properly"
# Add localhost redirects to /etc/hosts for both API and PostHog endpoints
echo "127.0.0.1 e.systeminit.com" >> /etc/hosts
echo "127.0.0.1 api.systeminit.com" >> /etc/hosts
# Set environment variables to use HTTP instead of HTTPS
export SI_BASE_URL="http://127.0.0.1:8444"
export POSTHOG_HOST="http://127.0.0.1:8443"
# Switch to deno user and execute the command
exec su-exec deno env SI_API_TOKEN="$SI_API_TOKEN" SI_WORKSPACE_ID="$SI_WORKSPACE_ID" SI_BASE_URL="$SI_BASE_URL" POSTHOG_HOST="$POSTHOG_HOST" /si-mcp-server stdio
