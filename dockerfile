FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y xrdp xfce4 xfce4-goodies && \
    echo "xfce4-session" >~/.xsession && \
    service xrdp start

EXPOSE 3389

CMD ["/usr/sbin/xrdp", "-nodaemon"]
