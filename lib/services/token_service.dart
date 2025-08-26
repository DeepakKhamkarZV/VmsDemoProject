import '../models/visitor_model.dart';

class Token {
  final int id;
  final VisitorModel visitor;
  String status; // waiting, inProgress, completed
  DateTime eta; // estimated time of service
  bool isVip;

  Token({
    required this.id,
    required this.visitor,
    this.status = "waiting",
    DateTime? eta,
    this.isVip = false,
  }) : eta = eta ?? DateTime.now();
}

class TokenService {
  static final TokenService _instance = TokenService._internal();
  factory TokenService() => _instance;
  TokenService._internal();

  final List<Token> _queue = [];
  int _lastId = 0;

  /// Generate a new token
  Token generateToken(VisitorModel visitor, {bool isVip = false}) {
    _lastId++;
    final token = Token(
      id: _lastId,
      visitor: visitor,
      isVip: isVip,
      eta: DateTime.now().add(Duration(minutes: 5 * _lastId)), // mock ETA
    );

    if (isVip) {
      // VIPs inserted before first waiting standard token
      int index = _queue.indexWhere((t) => !t.isVip && t.status == "waiting");
      if (index == -1) {
        _queue.add(token);
      } else {
        _queue.insert(index, token);
      }
    } else {
      _queue.add(token);
    }

    return token;
  }

  /// Get current token in progress
  Token? getCurrentToken() {
    try {
      return _queue.firstWhere((t) => t.status == "inProgress");
    } catch (_) {
      return _queue.isNotEmpty ? _queue.first : null;
    }
  }

  /// Get next waiting token
  Token? getNextToken() {
    try {
      return _queue.firstWhere((t) => t.status == "waiting");
    } catch (_) {
      return null;
    }
  }

  /// Promote next token to inProgress
  Token? promoteNextToken() {
    final next = getNextToken();
    if (next != null) {
      setTokenInProgress(next.id);
    }
    return next;
  }

  /// Set a token in progress
  void setTokenInProgress(int tokenId) {
    for (var t in _queue) {
      if (t.id == tokenId) {
        t.status = "inProgress";
      } else if (t.status == "inProgress") {
        t.status = "waiting"; // ensure only one in progress
      }
    }
  }

  /// Complete token
  void completeToken(int tokenId) {
    for (var t in _queue) {
      if (t.id == tokenId) {
        t.status = "completed";
      }
    }
    promoteNextToken(); // auto promote
  }

  /// Delay tokens after criteria
  void delayTokens({
    required Duration delay,
    required String message,
    int? startAfterTokenId,
  }) {
    bool delayStarted = startAfterTokenId == null;

    for (var t in _queue) {
      if (!delayStarted) {
        if (t.id == startAfterTokenId) {
          delayStarted = true;
          continue;
        }
      } else {
        if (t.status == "waiting") {
          t.eta = t.eta.add(delay);
          _mockSmsNotify(t.visitor, message, t.eta);
        }
      }
    }
  }

  /// Mark token as VIP
  void markAsVip(int tokenId) {
    final tokenIndex = _queue.indexWhere((t) => t.id == tokenId);
    if (tokenIndex != -1) {
      final token = _queue.removeAt(tokenIndex);
      token.isVip = true;
      // Insert VIP before standard waiting tokens
      int insertIndex =
          _queue.indexWhere((t) => !t.isVip && t.status == "waiting");
      if (insertIndex == -1) {
        _queue.add(token);
      } else {
        _queue.insert(insertIndex, token);
      }
    }
  }

  /// Export visitor logs (basic mock)
  List<Map<String, dynamic>> exportLogs() {
    return _queue
        .map((t) => {
              "id": t.id,
              "visitor": t.visitor.name,
              "status": t.status,
              "eta": t.eta.toIso8601String(),
              "isVip": t.isVip,
            })
        .toList();
  }

  /// Debug: all tokens
  List<Token> getAllTokens() => _queue;

  /// Mock SMS log
  void _mockSmsNotify(VisitorModel visitor, String message, DateTime eta) {
    print(
        "[SMS to ${visitor.mobile}] $message. Your updated ETA: ${eta.toLocal()}");
  }
}
