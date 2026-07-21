ARG PG_EG_VER
FROM postgres:${PG_EG_VER}

ARG PG_FW_VER

# Passwords baked into image
ARG PG_PG_PWD
ARG PG_FB_OWNER_PASSWORD
ARG PG_FB_DDL_FLYWAY_PASSWORD
ARG PG_FB_DML_API_PASSWORD
ARG PG_KC_OWNER_PASSWORD

ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=${PG_PG_PWD}
ENV POSTGRES_DB=postgres
ENV POSTGRES_FB_OWNER_PASSWORD=${PG_FB_OWNER_PASSWORD}
ENV POSTGRES_FB_DDL_FLYWAY_PASSWORD=${PG_FB_DDL_FLYWAY_PASSWORD}
ENV POSTGRES_FB_DML_API_PASSWORD=${PG_FB_DML_API_PASSWORD}
ENV POSTGRES_KC_OWNER_PASSWORD=${PG_KC_OWNER_PASSWORD}
RUN test -n "${PG_FW_VER}" && echo "PG_FW_VER=${PG_FW_VER}"
RUN test -n "${POSTGRES_PASSWORD}" && echo "POSTGRES_PASSWORD=${POSTGRES_PASSWORD}"
RUN test -n "${POSTGRES_FB_OWNER_PASSWORD}" && echo "POSTGRES_FB_OWNER_PASSWORD=${POSTGRES_FB_OWNER_PASSWORD}"
RUN test -n "${POSTGRES_FB_DDL_FLYWAY_PASSWORD}" && echo "POSTGRES_FB_DDL_FLYWAY_PASSWORD=${POSTGRES_FB_DDL_FLYWAY_PASSWORD}"
RUN test -n "${POSTGRES_FB_DML_API_PASSWORD}" && echo "POSTGRES_FB_DML_API_PASSWORD=${POSTGRES_FB_DML_API_PASSWORD}"
RUN test -n "${POSTGRES_KC_OWNER_PASSWORD}" && echo "POSTGRES_KC_OWNER_PASSWORD=${POSTGRES_KC_OWNER_PASSWORD}"

# Flyway
COPY migrations/ /migrations

# Install dependencies
RUN apt-get update && apt-get install -y curl ca-certificates tar openjdk-21-jre-headless

# Download Flyway
RUN echo "Downloading Flyway from: https://github.com/flyway/flyway/releases/download/flyway-${PG_FW_VER}/flyway-commandline-${PG_FW_VER}.tar.gz" && \
    curl -fSL "https://github.com/flyway/flyway/releases/download/flyway-${PG_FW_VER}/flyway-commandline-${PG_FW_VER}.tar.gz" \
    -o /tmp/flyway.tar.gz

# Extract Flyway
RUN tar -xzf /tmp/flyway.tar.gz -C /opt

# Show extracted files
RUN ls -la /opt && find /opt -maxdepth 3

# Create symlink to the actual executable
RUN ln -sf /opt/flyway-${PG_FW_VER}/flyway /usr/local/bin/flyway

# Verify installation
RUN java -version
RUN /usr/local/bin/flyway -v

# Show migration files copied into image
RUN echo "Migration files:" && find /migrations -type f -print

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