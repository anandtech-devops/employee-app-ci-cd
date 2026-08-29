FROM amazoncorretto:21

WORKDIR /app

COPY target/employee-app-1.0.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
