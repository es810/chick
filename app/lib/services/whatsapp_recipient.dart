/// Local mobile numbers belong to Egypt. Never guess a partial recipient.
String? whatsAppRecipient(String? phone) {
  var number = (phone ?? '').replaceAllMapped(RegExp('[٠-٩۰-۹]'), (match) {
    return (match[0]!.codeUnitAt(0) & 15).toString();
  }).replaceAll(RegExp(r'[ ()\-\u00a0\u200e\u200f]'), '');
  final international = number.startsWith('+') || number.startsWith('00');
  number = number.replaceFirst(RegExp(r'^(\+|00)'), '');
  if (!international && RegExp(r'^0?1[0125]\d{8}$').hasMatch(number)) {
    number = '20${number.substring(number.length - 10)}';
  }
  if (number.startsWith('20')) {
    if (!RegExp(r'^201[0125]\d{8}$').hasMatch(number)) return null;
  } else if (!international || !RegExp(r'^[1-9]\d{7,14}$').hasMatch(number)) {
    return null;
  }
  return '$number@s.whatsapp.net';
}
