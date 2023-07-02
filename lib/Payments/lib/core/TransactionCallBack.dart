import 'package:vidalossa/Payments/lib/models/responses/charge_response.dart';

abstract class TransactionCallBack {
  onTransactionComplete(ChargeResponse? chargeResponse);
}
