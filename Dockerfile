
# Build stage
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy project file and restore dependencies
COPY ["Personal Portfolio.csproj", "./"]
RUN dotnet restore "./Personal Portfolio.csproj"

# Copy source code and publish
COPY . .
RUN dotnet publish "./Personal Portfolio.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

# Render web service port
ENV ASPNETCORE_HTTP_PORTS=10000
EXPOSE 10000

ENTRYPOINT ["dotnet", "Personal_Portfolio.dll"]
