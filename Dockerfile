# Stage 1: Build the WAR using Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Stage 2: Run it with Tomcat
FROM tomcat:10.1-jdk17
WORKDIR /usr/local/tomcat/webapps/

# Remove default ROOT app
RUN rm -rf ROOT

# Copy your WAR file as ROOT.war
COPY --from=build /app/target/*.war ./ROOT.war

# Expose the default Tomcat port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
