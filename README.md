# Lab8 - Room Reservation System (JPA/Hibernate)

A Java application demonstrating JPA and Hibernate ORM concepts through a room reservation management system.

## Overview

This project models a meeting room booking system where users can reserve rooms equipped with various equipment. It covers core JPA features including entity mapping, relationships, validation, second-level caching, and performance reporting.

## Technologies

- **Java** (source level 25)
- **JPA 2.2** (`javax.persistence`)
- **Hibernate 5.6** (ORM provider)
- **MySQL 8** (database)
- **Ehcache 2.10** (second-level cache)
- **Hibernate Validator 6.2** (bean validation)
- **Maven** (build tool)

## Project Structure

```
src/main/java/com/example/
├── model/
│   ├── Salle.java            # Room entity
│   ├── Reservation.java      # Booking entity
│   ├── Utilisateur.java      # User entity
│   ├── Equipement.java       # Equipment entity
│   └── StatutReservation.java# Reservation status enum
├── repository/
│   ├── SalleRepository.java
│   ├── SalleRepositoryImpl.java
│   ├── ReservationRepository.java
│   └── ReservationRepositoryImpl.java
├── service/
│   ├── SalleService.java
│   ├── SalleServiceImpl.java
│   ├── ReservationService.java
│   └── ReservationServiceImpl.java
├── util/
│   ├── DataInitializer.java
│   ├── DatabaseMigrationTool.java
│   ├── PaginationResult.java
│   └── PerformanceReport.java
├── test/
│   └── TestScenarios.java
├── App.java
└── Main.java
```

## Data Model

- **Salle** (Room) — has a name, capacity, location info (building, floor, number), and a set of equipment. One room can have many reservations.
- **Reservation** — links a user to a room for a time period, with a status (`CONFIRMEE`, etc.) and an optional reason.
- **Utilisateur** (User) — the person making a reservation.
- **Equipement** (Equipment) — items available in rooms (many-to-many with rooms).

## Demo



https://github.com/user-attachments/assets/fe49a580-999f-49af-bf5f-546c7af63f7e




---

## Key JPA Features Demonstrated

- `@Entity`, `@Table`, `@Id`, `@GeneratedValue`
- `@OneToMany`, `@ManyToOne`, `@ManyToMany` relationships
- `@Version` for optimistic locking
- Bean validation with `@NotBlank`, `@NotNull`, `@Min`, `@Size`, `@AssertTrue`
- Second-level cache with `@Cacheable` and Ehcache
- Query cache and Hibernate statistics
- Pagination support via `PaginationResult`
