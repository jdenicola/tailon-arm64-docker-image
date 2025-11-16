FROM python:3.9.19-alpine
WORKDIR /tailon
COPY wrapper.sh .
COPY patch-tailon.sh .
COPY tailon-config.yml .
RUN apk add --no-cache gettext gawk
RUN python3 -m pip install tailon==1.4.3
RUN sh patch-tailon.sh
CMD ["sh", "wrapper.sh"]

