FROM python:3.13-trixie

RUN apt-get update && apt-get install curl \
  git -y && \
  curl -L -O https://go.dev/dl/go1.27.5.linux-amd64.tar.gz && \
  tar -xvf go1.27.5.linux-amd64.tar.gz && \
  mv go /usr/local

ENV PATH="/usr/local/go/bin:${PATH}"

RUN git clone --depth 1 https://chromium.googlesource.com/catapult
RUN git clone https://chromium.googlesource.com/webpagereplay /catapult/web_page_replay_go && \
  cd /catapult/web_page_replay_go && git checkout dd6cdfbf37191ab315566a02c3c4e85b71ee57ba
RUN pip install six
COPY build.py /build.py
ENTRYPOINT ["/build.py"]
