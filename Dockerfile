FROM tomcat:10.1-jdk17-temurin

# Set working directory
WORKDIR /usr/local/tomcat

# Restore default webapps (welcome page)
RUN cp -r webapps.dist/* webapps/

# Set JVM options
ENV CATALINA_OPTS="-Xms256m -Xmx512m"

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]

