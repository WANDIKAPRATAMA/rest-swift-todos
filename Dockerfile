FROM swift:5.10-noble

WORKDIR /app

COPY Package.swift ./
COPY Sources ./Sources
COPY Tests ./Tests

RUN swift package resolve
RUN swift build -c release

EXPOSE 5000

CMD [".build/release/App"]
