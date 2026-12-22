# Publica la API y la web de 4LINE en un solo servicio, sin cambiar el repo original.
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG REF=main
RUN apt-get update && apt-get install -y --no-install-recommends git python3 && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 -b $REF https://github.com/JoanCordero/4line.git /src
WORKDIR /src
RUN dotnet publish src/FourLine.Api -c Release -o /out/api && dotnet publish src/FourLine.Web -c Release -o /out/web

FROM mcr.microsoft.com/dotnet/aspnet:10.0
RUN apt-get update && apt-get install -y --no-install-recommends nginx gettext-base && rm -rf /var/lib/apt/lists/*
COPY --from=build /out/api /app/api
COPY --from=build /out/web/wwwroot /app/web
COPY nginx.conf.template start.sh /app/
RUN chmod +x /app/start.sh
CMD ["/app/start.sh"]
