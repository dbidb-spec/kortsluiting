# Zo draait het spel op internet (Render, of elke andere host die Docker kent).
FROM denoland/deno:2.9.10
WORKDIR /app
# Pakketjes uit tools/online.ps1; ADD pakt ze meteen uit.
ADD spel.tar.gz beeld1.tar.gz beeld2.tar.gz ./
RUN deno run --allow-read=public --allow-write=public server/pak.js public
ENV DENO_NO_UPDATE_CHECK=1
USER deno
EXPOSE 8080
CMD ["run", "--no-lock", "--no-prompt", "--allow-net", "--allow-read=public", "--allow-env=PORT", "--allow-sys=networkInterfaces", "server/main.js"]