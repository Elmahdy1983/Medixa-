enum PaymentChoice { online, cash }

enum TransferMethod { instapay, vodafone }

/// حسابات استلام الدفع. TODO: حطي الحسابات الحقيقية (أو هاتيها من الـ API)
class PaymentAccounts {
  const PaymentAccounts._();

  static const instapayLink = 'https://instapay.medixa.eg/pay';
  static const instapayDisplay = 'instapay.medixa.eg/pay';
  static const vodafoneNumber = '01000000482';
}