FROM jrottenberg/ffmpeg:4.4-ubuntu
WORKDIR /app
COPY . .
RUN chmod +x start.sh
CMD ["./start.sh"]
