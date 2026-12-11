
# Base OS
FROM registry.access.redhat.com/ubi9/ubi:9.6

# Install Java and required utilities
RUN dnf install -y \
    java-17-openjdk-headless \
    unzip \
    shadow-utils \
    && dnf clean all

# Configure Java environment
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Create JBoss user
RUN groupadd -g 1001 jboss && \
    useradd -u 1001 -g 1001 -m jboss

# Create JBoss installation directory
RUN mkdir -p /opt/jboss-eap && \
    chown -R 1001:1001 /opt/jboss-eap

# Set working directory
WORKDIR /opt/jboss-eap

# Run container as non-root user
USER 1001

# Expose default JBoss port
EXPOSE 8080

# Temporary command until JBoss is installed
CMD ["sleep", "infinity"]

