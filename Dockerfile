FROM maven:3-openjdk-8 AS build
WORKDIR /app
COPY . .
RUN mvn clean package

FROM eclipse-temurin:8-jre
WORKDIR /app
COPY --from=build /app/target/QiuMo-Jetbrains-Help.jar QiuMo-Jetbrains-Help.jar
ENV TZ=Asia/Shanghai
ENV XBASE64_DOMAIN=mihuyo.cc
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
EXPOSE 10768
ENTRYPOINT ["java", "-jar", "QiuMo-Jetbrains-Help.jar"]
