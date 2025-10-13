# Use an official Maven image to build the project
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Copy all files and build the project
COPY . .
RUN mvn clean package -DskipTests

# Use a lightweight JDK image for running
FROM eclipse-temurin:17-jdk
WORKDIR /app

# Copy built JAR file from the previous stage
COPY --from=build /app/target/*.war /app/DineSwift.war

# Expose the port your app runs on (usually 8080 for Tomcat)
EXPOSE 8080

# Run the WAR file using Tomcat (embedded)
CMD ["java", "-jar", "DineSwift.war"]
