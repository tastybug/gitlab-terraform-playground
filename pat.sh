#!/usr/bin/env bash
set -euo pipefail

GITLAB_URL="http://localhost:8080"
ROOT_USER="root"
ROOT_PASSWORD="MyStrongPassword123"
TOKEN_NAME="tf-token"

# Temporary cookie jar
COOKIE_JAR=$(mktemp)

# 1. Log in and store session cookie
curl -s -c "$COOKIE_JAR" \
     -X POST "$GITLAB_URL/users/sign_in" \
     -H "Content-Type: application/x-www-form-urlencoded" \
     --data "user[login]=$ROOT_USER&user[password]=$ROOT_PASSWORD" >/dev/null

# 2. Create the PAT
response=$(curl -s -b "$COOKIE_JAR" \
     -X POST "$GITLAB_URL/-/profile/personal_access_tokens" \
     -H "Content-Type: application/x-www-form-urlencoded" \
     --data "personal_access_token[name]=$TOKEN_NAME" \
     --data "personal_access_token[scopes][]=api" \
     --data "personal_access_token[expires_at]=")

rm -f "$COOKIE_JAR"

# 3. Extract and print the token
# The token starts with "glpat-"
echo "$response" | grep -o 'glpat-[a-zA-Z0-9_-]\+' || {
  echo "Failed to extract token. Full response:"
  echo "$response"
  exit 1
}

