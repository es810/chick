import 'package:chicken_farm/services/whatsapp_recipient.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes Egyptian mobile numbers to the same WhatsApp chat', () {
    for (final phone in [
      '01012345678',
      '1012345678',
      '201012345678',
      '+20 (10) 1234-5678',
      '00201012345678',
      '٠١٠١٢٣٤٥٦٧٨',
      '۰۱۰۱۲۳۴۵۶۷۸',
    ]) {
      expect(whatsAppRecipient(phone), '201012345678@s.whatsapp.net');
    }
  });

  test('preserves explicit foreign country codes', () {
    expect(whatsAppRecipient('+966501234567'), '966501234567@s.whatsapp.net');
  });

  test('leaves the recipient unset for missing or ambiguous numbers', () {
    for (final phone in [
      null,
      '',
      '0101234',
      '0101234567',
      '01012345678/01112345678',
      '01012345678 ext 5',
      '2010123456789',
      '201012345678@g.us',
    ]) {
      expect(whatsAppRecipient(phone), isNull);
    }
  });
}
