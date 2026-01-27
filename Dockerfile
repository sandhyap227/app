<<<<<<< HEAD
FROM tomcat:9.0-jdk17-temurin

# Remove default web apps (optional, but common for production)
RUN rm -rf /usr/local/tomcat/webapps/*


COPY myapp.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

=======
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
>>>>>>> 741a686f6e051aeee133ee09bc846071e42ffe83
CMD ["catalina.sh", "run"]

