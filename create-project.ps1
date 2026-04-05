$projectName = "HumanResourceErp"
$classlibModules = "Domain", "Application", "Infrastructure"
$solution = "$projectName.slnx"

# create solution (.slnx is the default in .NET 10; set explicitly here)
dotnet new sln -n $projectName --format slnx

# class library projects (layers)
$classlibModules | ForEach-Object {
  dotnet new classlib -n "$projectName.$_" -o "$projectName.$_" -f net10.0
}

# Web API
dotnet new webapi -n "$projectName.WebApi" -o "$projectName.WebApi" -f net10.0

# test project
dotnet new xunit -n "$projectName.UnitTest" -o "$projectName.UnitTest" -f net10.0

dotnet sln $solution add "$projectName.Domain/$projectName.Domain.csproj"
dotnet sln $solution add "$projectName.Application/$projectName.Application.csproj"
dotnet sln $solution add "$projectName.Infrastructure/$projectName.Infrastructure.csproj"
dotnet sln $solution add "$projectName.UnitTest/$projectName.UnitTest.csproj"
dotnet sln $solution add "$projectName.WebApi/$projectName.WebApi.csproj"

# project references (clean architecture)
dotnet add "$projectName.Application/$projectName.Application.csproj" reference "$projectName.Domain/$projectName.Domain.csproj"
dotnet add "$projectName.Infrastructure/$projectName.Infrastructure.csproj" reference "$projectName.Application/$projectName.Application.csproj"
dotnet add "$projectName.WebApi/$projectName.WebApi.csproj" reference "$projectName.Application/$projectName.Application.csproj"
dotnet add "$projectName.WebApi/$projectName.WebApi.csproj" reference "$projectName.Infrastructure/$projectName.Infrastructure.csproj"
dotnet add "$projectName.UnitTest/$projectName.UnitTest.csproj" reference "$projectName.Application/$projectName.Application.csproj"

# add .gitkeep to empty folders
Get-ChildItem -Recurse -Directory | Where-Object {
  -not (Get-ChildItem $_ -File -Force)
} | ForEach-Object {
  New-Item "$($_.FullName)\.gitkeep" -ItemType File | Out-Null
}

dotnet build $solution