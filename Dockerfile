FROM redhat/ubi10-minimal:latest
MAINTAINER IT-DT team (service@it-dt.pl) 

ENV PATH=$PATH:/usr/ProReports.utf8
ENV VERSION=3.2.29h.r64
ENV RELEASE=261231
ENV JAVA_HOME=/usr/ProReports.utf8/JRE/openjdk1.8.0_514
ENV TZ=Europe/Warsaw

EXPOSE 8080
EXPOSE 8443

RUN microdnf install -y \
    ca-certificates \
    tzdata \
    libstdc++ \
    zlib \
    gzip \
    python3 \
    tar \
    shadow-utils \
    libxcrypt-compat \
    procps \
    && microdnf clean all
    
RUN cd /usr/ && \
    curl  "https://s3.eu-central-1.amazonaws.com/proreports/ProReports-v${VERSION}-utf8/ProReports.utf8-lin.tar.gz" -o - | tar xvzf - &&\
    useradd -U prorepo && \
    chown -R prorepo:prorepo ProReports.utf8 && \
    cd /usr/ProReports.utf8 
USER prorepo
WORKDIR /usr/ProReports.utf8
CMD ["/bin/sh","-c","/usr/ProReports.utf8/start-docker.sh"]
