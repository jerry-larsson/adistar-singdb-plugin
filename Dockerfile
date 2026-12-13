# Rebuild only the database provider against the exact deployed host contract.
ARG ADISTAR_BASE
FROM ${ADISTAR_BASE} AS game
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
ENV AdistarRuntime=/contract
COPY --from=game /app/Adistar.Catalog.dll /contract/
COPY Directory.Build.props .
COPY src/ src/
RUN dotnet build src/Database.csproj -c Release -o /plugin
FROM game
COPY --from=build /plugin/Adistar.Source.Database.dll /app/plugins/database/
