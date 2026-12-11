// market_stall_helper.dart
// The Market Stall Helper for Ekai's tilapia stall at Kalokol.
// Run with: dart run market_stall_helper.dart

// ---------- Stall data ----------
const int pricePerKg = 250; // Kenya shillings (KES) per kilogram
const int discountFromKg = 10; // discount starts at this many kg
const int discountPercent = 10; // percent taken off the total

// ---------- 1. The stall card ----------
/// Prints a neat card. owner, stall and town are required;
/// phone is optional and defaults to 'Not available'.
void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('+${'-' * 32}+');
  print(_cardLine('Stall : $stall'));
  print(_cardLine('Owner : $owner'));
  print(_cardLine('Town  : $town'));
  print(_cardLine('Phone : $phone'));
  print('+${'-' * 32}+');
}

/// One line of the card, padded so the right edge lines up.
String _cardLine(String text) {
  return '| ${text.padRight(30)} |';
}

// ---------- 2. Total price ----------
/// Price before any discount.
int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

// ---------- 3. The discount rule ----------
/// 10 kg or more takes 10 percent off the total.
/// ~/ keeps whole shillings.
int applyDiscount(int total, int kg) {
  if (kg >= discountFromKg) {
    int discountAmount = total * discountPercent ~/ 100;
    return total - discountAmount;
  }
  return total;
}

// ---------- 5. Today's sales ----------
/// Advice based on the day's total sales.
String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}

void main() {
  // 1. Stall card
  print('--- 1. Stall card ---');
  printStallCard(owner: 'Ekai', stall: "Ekai's Fish Stall", town: 'Kalokol');

  // 2. Total price (price per kilogram kept in a variable)
  print('\n--- 2. Total price ---');
  int kg = 7;
  int total = calculateTotal(kg, pricePerKg);
  print('$kg kg at KES $pricePerKg per kg = KES $total');

  // 4. Price list with the discount applied
  print('\n--- 4. Price list ---');
  for (int weight = 1; weight <= 12; weight++) {
    int normal = calculateTotal(weight, pricePerKg);
    int price = applyDiscount(normal, weight);
    print('  ${weight.toString().padLeft(2)} kg  ->  '
        'KES ${price.toString().padLeft(5)}');
  }

  // 5. Today's sales: 14 kg sold
  print("\n--- 5. Today's sales ---");
  int soldKg = 14;
  int soldTotal = applyDiscount(calculateTotal(soldKg, pricePerKg), soldKg);
  print('Sold $soldKg kg, total KES $soldTotal');
  print('Advice: ${marketAdvice(soldTotal)}');

  // 6. Saving for a solar panel
  print('\n--- 6. Solar panel savings ---');
  int panelCost = 12000;
  int weeklySaving = 1500;
  int saved = 0;
  int weeks = 0;
  while (saved < panelCost) {
    saved += weeklySaving;
    weeks++;
  }
  print('A KES $panelCost solar panel takes $weeks weeks '
      'at KES $weeklySaving a week.');
}
