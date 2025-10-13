# Step 1: Use Maven to build your WAR
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Step 2: Deploy WAR into Tomcat
FROM tomcat:10.1-jdk17
WORKDIR /usr/local/tomcat/webapps/
RUN rm -rf ROOT
COPY --from=build /app/target/*.war ./ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
