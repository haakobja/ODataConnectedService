# Make sure to synchronize this dotnet version with the one in the project
ARG DOTNET_VERSION="6.0"
FROM mcr.microsoft.com/dotnet/sdk:$DOTNET_VERSION as base

RUN mkdir /workspace

ADD . /workspace

WORKDIR /workspace/src

RUN dotnet build --configuration=Release Microsoft.OData.Cli

FROM mcr.microsoft.com/dotnet/sdk:$DOTNET_VERSION

RUN mkdir /app

COPY --from=base /workspace/src/Microsoft.OData.Cli/bin/Release/net6.0/ /app

RUN mkdir /workspace
WORKDIR /workspace

ENTRYPOINT ["dotnet", "/app/Microsoft.OData.Cli.dll"]