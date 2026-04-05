#!/usr/bin/env bash
set -euo pipefail

projectName="HumanResourceErp"
classlibModules="Domain Application Infrastructure"
solution="$projectName.slnx"

# create solution (.slnx is the default in .NET 10; set explicitly here)
dotnet new sln -n "$projectName" --format slnx

for module in $classlibModules; do
  dotnet new classlib -n "$projectName.$module" -o "$projectName.$module" -f net10.0
done

dotnet new webapi -n "$projectName.WebApi" -o "$projectName.WebApi" -f net10.0
dotnet new xunit -n "$projectName.UnitTest" -o "$projectName.UnitTest" -f net10.0

dotnet sln "$solution" add "$projectName.Domain/$projectName.Domain.csproj"
dotnet sln "$solution" add "$projectName.Application/$projectName.Application.csproj"
dotnet sln "$solution" add "$projectName.Infrastructure/$projectName.Infrastructure.csproj"
dotnet sln "$solution" add "$projectName.UnitTest/$projectName.UnitTest.csproj"
dotnet sln "$solution" add "$projectName.WebApi/$projectName.WebApi.csproj"

# project references (clean architecture)
dotnet add "$projectName.Application/$projectName.Application.csproj" reference "$projectName.Domain/$projectName.Domain.csproj"
dotnet add "$projectName.Infrastructure/$projectName.Infrastructure.csproj" reference "$projectName.Application/$projectName.Application.csproj"
dotnet add "$projectName.WebApi/$projectName.WebApi.csproj" reference "$projectName.Application/$projectName.Application.csproj"
dotnet add "$projectName.WebApi/$projectName.WebApi.csproj" reference "$projectName.Infrastructure/$projectName.Infrastructure.csproj"
dotnet add "$projectName.UnitTest/$projectName.UnitTest.csproj" reference "$projectName.Application/$projectName.Application.csproj"

# add .gitkeep to empty folders
find . -type d -empty -exec touch {}/.gitkeep \;

dotnet build "$solution"