FROM ubuntu:20.04

RUN apt update && apt install -y git build-essential curl

RUN git clone https://github.com/TelegramMessenger/MTProxy.git
WORKDIR /MTProxy

RUN make

ENV PORT=443
ENV SECRET=00000000000000000000000000000000

CMD ./objs/bin/mtproto-proxy -u nobody -p 8888 -H $PORT -S $SECRET --aes-pwd proxy-secret proxy-multi.conf -M 1
