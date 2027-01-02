class BackendSettings {
  final String? ipAddr;
  final int? port;

  const BackendSettings({
    this.ipAddr,
    this.port,
  });

  String get baseUrl => "http://$ipAddr:$port";
  bool get isUnset => ipAddr == null || port == null;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackendSettings &&
            other.ipAddr == ipAddr &&
            other.port == port);
  }

  @override
  int get hashCode => Object.hash(ipAddr, port);
}
