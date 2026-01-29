import 'package:grpc/grpc.dart';

/// Provides a configured gRPC [ClientChannel] for the app.
///
/// It targets `localhost:50051` using insecure
/// credentials, which is suitable for local development.
///
/// For production, use TLS credentials and inject host/port via config.
class GrpcClient {
  late final ClientChannel _channel;

  /// Creates a gRPC client channel for the configured host/port.
  GrpcClient() {
    _channel = ClientChannel(
      'localhost',
      port: 50051,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
  }

  ClientChannel get channel => _channel;

  /// Closes the conexion and releases resources.
  Future<void> shutdown() async {
    await _channel.shutdown();
  }
}
