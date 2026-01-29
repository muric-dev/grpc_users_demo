# Flutter gRPC Users Demo

A demonstration project for the _Flutter Meetup Angers_, showcasing how to consume a gRPC API in Flutter.

## 📚 Tech Stack & Libraries

This project uses a specific set of libraries for using grpc and proto in Flutter.

- **[grpc](https://pub.dev/packages/grpc) & [protobuf](https://pub.dev/packages/protobuf)**: The core communication layer. Protocol Buffers provide the strongly-typed contract (`user.proto`), and gRPC handles the efficient HTTP/2 transport.



## 🏗 Why gRPC?

- **Performance**: Binary serialization is smaller and faster than JSON.
- **Contract-First**: The `.proto` file is the single source of truth. No more guessing field names or types; if the backend changes the proto, the frontend code fails to compile immediately.
