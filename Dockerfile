# ===========================
# Stage 1: Build the WAR file
# ===========================
FROM maven:3.9.6-eclipse-temurin-17 AS build

# Set working directory
WORKDIR /app

# Copy all project files
COPY . .

# Build the project without running tests
RUN mvn clean package -DskipTests


# ===========================
# Stage 2: Run with Tomcat
# ===========================
FROM tomcat:10.1-jdk17

# Remove the default ROOT app
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy your WAR file from build stage to Tomcat
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Expose port 8080
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
