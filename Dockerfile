FROM ubuntu:24.04

COPY periodlink /usr/local/bin/periodlink
COPY application.yml.example /etc/periodlink/application.yml

WORKDIR /etc/periodlink
EXPOSE 2333
ENTRYPOINT ["/usr/local/bin/periodlink"]
