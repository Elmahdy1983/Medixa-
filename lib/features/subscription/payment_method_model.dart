import 'package:flutter/material.dart';

class PaymentMethodModel {
  final String name;
  final String account;
  final IconData icon;

  const PaymentMethodModel({
    required this.name,
    required this.account,
    required this.icon,
  });
}

// TODO: حطي الحسابات الحقيقية بدل القيم دي
const paymentMethods = [
  PaymentMethodModel(
    name: 'InstaPay',
    account: 'medixa@instapay',
    icon: Icons.account_balance_outlined,
  ),
  PaymentMethodModel(
    name: 'Vodafone Cash',
    account: '01000000000',
    icon: Icons.phone_android_outlined,
  ),
];