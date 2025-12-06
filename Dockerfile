FROM alpine:latest

# Install supabase cli
RUN apk add --no-cache libc6-compat curl jq && \
  VERSION=$(curl -s https://api.github.com/repos/supabase/cli/releases/latest | jq -r '.tag_name' | sed 's/v//') && \
  wget https://github.com/supabase/cli/releases/download/v${VERSION}/supabase_${VERSION}_linux_amd64.apk && \
  apk add --no-cache --allow-untrusted supabase_${VERSION}_linux_amd64.apk && \
  rm supabase_${VERSION}_linux_amd64.apk && \
  apk del curl jq