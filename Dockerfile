FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

FROM tomcat:10.1-jdk21-temurin

RUN mkdir -p /usr/local/tomcat/data

COPY --from=build /app/target/candlestore.war \
    /usr/local/tomcat/webapps/candlestore.war

ENV JAVA_TOOL_OPTIONS="-Dcandlestore.db=jdbc:derby:/usr/local/tomcat/data/candlestoredb-v2;create=true"

VOLUME ["/usr/local/tomcat/data"]

EXPOSE 8080

CMD ["catalina.sh", "run"]