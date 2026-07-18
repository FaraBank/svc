ARG PG_EG_VER
FROM postgres:${PG_EG_VER}

ARG PG_FW_VER

# Passwords baked into image
ARG POSTGRES_FB_OWNER_PASSWORD
ARG POSTGRES_FB_DDL_FLYWAY_PASSWORD
ARG POSTGRES_FB_DML_API_PASSWORD
ARG POSTGRES_KC_OWNER_PASSWORD

ENV POSTGRES_FB_OWNER_PASSWORD=${POSTGRES_FB_OWNER_PASSWORD}
ENV POSTGRES_FB_DDL_FLYWAY_PASSWORD=${POSTGRES_FB_DDL_FLYWAY_PASSWORD}
ENV POSTGRES_FB_DML_API_PASSWORD=${POSTGRES_FB_DML_API_PASSWORD}
ENV POSTGRES_KC_OWNER_PASSWORD=${POSTGRES_KC_OWNER_PASSWORD}
RUN test -n "${PG_FW_VER}" && echo "PG_FW_VER=${PG_FW_VER}"

# Flyway
COPY migrations/ /migrations

# Install dependencies
RUN apt-get update && apt-get install -y curl ca-certificates tar

# Download Flyway
RUN echo "Downloading Flyway from: https://repo1.maven.org/maven2/org/flywaydb/flyway-commandline/${PG_FW_VER}/flyway-commandline-${PG_FW_VER}-linux-x64.tar.gz" && \
    curl -fSL "https://repo1.maven.org/maven2/org/flywaydb/flyway-commandline/${PG_FW_VER}/flyway-commandline-${PG_FW_VER}-linux-x64.tar.gz" \
    -o /tmp/flyway.tar.gz

# Verify downloaded file
RUN ls -lh /tmp/flyway.tar.gz && file /tmp/flyway.tar.gz

# Extract Flyway
RUN tar -xzf /tmp/flyway.tar.gz -C /opt

# Create Flyway command
RUN ln -s /opt/flyway-${PG_FW_VER}/flyway /usr/local/bin/flyway

# Verify Flyway installation
RUN flyway -v

# Show migration files copied into image
RUN echo "Migration files:" && find /migrations -type f -print

# Run migration with detailed output
RUN flyway -X -locations=filesystem:/migrations migrate

# Cleanup
RUN apt-get remove -y curl && \
    apt-get autoremove -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Initialization
COPY pg.sh /docker-entrypoint-initdb.d/01-init.sh

# Script executed after PostgreSQL is ready
COPY fw.sh /docker-entrypoint-initdb.d/99-fw.sh

RUN chmod +x \
    /docker-entrypoint-initdb.d/01-init.sh \
    /docker-entrypoint-initdb.d/99-fw.sh