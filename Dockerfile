FROM python:3.9

RUN apt update && apt install -y --no-install-recommends npm
RUN npm install -g yarn
RUN yarn global add ganache-cli@6.12.1
COPY requirements-dev.txt /tmp/
RUN pip install -r /tmp/requirements-dev.txt
COPY trezoaneon-brownie.patch /tmp/
COPY trezoaneon-brownie2.patch /tmp/
RUN cd /usr/local/lib/python3.9/site-packages && patch -p0 < /tmp/trezoaneon-brownie.patch && patch -p0 < /tmp/trezoaneon-brownie2.patch

WORKDIR /app
COPY . .
RUN yarn install
RUN brownie compile
