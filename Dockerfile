# Use an official Gradle image to build the project
FROM gradle:8.3-jdk17 AS build

# Set the working directory
WORKDIR /app

# Copy Gradle wrapper and build files first (for caching dependencies)
COPY gradle gradle
COPY gradlew .
COPY build.gradle .
COPY settings.gradle .

# Copy the rest of the source code
COPY src src

# Build the project (creates the jar in build/libs)
RUN ./gradlew build --no-daemon

# Use a smaller JDK image for runtime
FROM openjdk:17-jdk-slim

# Set the working directory
WORKDIR /app

# Copy the jar from the build stage
COPY --from=build /app/build/libs/*.jar app.jar

# Run the jar
ENTRYPOINT ["java", "-jar", "app.jar"]
