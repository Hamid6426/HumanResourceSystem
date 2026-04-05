# Human Resource System

This is a clean architecture implementation of a simple application. The application is designed to demonstrate the principles of clean architecture, including separation of concerns, dependency inversion, and testability.

## Modules

- **Domain**: Contains the core business logic and entities of the application. This module is independent of any external frameworks or libraries.
- **Application**: Contains the use cases and application services that orchestrate the business logic. This module depends on the Domain module but is independent of any external frameworks or libraries.
- **Infrastructure**: Contains the implementation of external dependencies, such as databases, APIs, and other services. This module depends on the Application module but is independent of the Domain module.
- **Unit Test**: Contains the unit tests for the application. This module depends on the Application module but is independent of the Domain and Infrastructure modules.
- **WebApi**: Contains the implementation of the web API for the application. This module depends on the Application module but is independent of the Domain and Infrastructure modules.

## Project Structure

```
- src
  - Domain
    - Entities
    - Repositories
    - Services
  - Application
    - UseCases
    - Services
  - Infrastructure
    - DataAccess
    - ExternalServices
  - UnitTest
    - ApplicationTests
  - WebApi
    - Controllers
    - Models
```
