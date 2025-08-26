import 'package:get/get.dart';
import '../services/token_service.dart';

class QueueController extends GetxController {
  final TokenService _service = TokenService();

  var currentToken = Rxn<Token>();
  var nextToken = Rxn<Token>();
  var tokens = <Token>[].obs;
  var adminMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    _refreshQueue();
  }

  Token addToken(visitor) {
    final token = _service.generateToken(visitor);
    tokens.assignAll(_service.getAllTokens());
    _refreshQueue();
    return token;
  }

  void setInProgress(int tokenId) {
    _service.setTokenInProgress(tokenId);
    tokens.assignAll(_service.getAllTokens());
    _refreshQueue();
  }

  void complete(int tokenId) {
    _service.completeToken(tokenId);
    tokens.assignAll(_service.getAllTokens());
    _refreshQueue();
  }

  void _refreshQueue() {
    currentToken.value = _service.getCurrentToken();
    nextToken.value = _service.getNextToken();
  }

  void updateAdminMessage(String msg) {
    adminMessage.value = msg;
  }
}
