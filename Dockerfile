FROM alpine:latest
WORKDIR /app
COPY . .
EXPOSE 32701
CMD ["sh"]
