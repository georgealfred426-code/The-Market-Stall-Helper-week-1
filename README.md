# Week 1: The Market Stall Helper

## What the program does and how to run it
`market_stall_helper.dart` works out prices for Ekai's tilapia stall at Kalokol. It prints a stall card, calculates a price, prints a price list from 1 to 12 kg with the discount applied, judges today's sales, and counts the weeks Ekai needs to save for a solar panel.

Run it from the project folder:

    dart run market_stall_helper.dart

The result of one run is saved in `output.txt`.

## How variables and types are used
- `owner`, `stall`, `town` and `phone` in `printStallCard` are `String` values, and `phone` has a default of 'Not available'.
- `pricePerKg` (250) and `discountFromKg` (10) are `int` values, and `pricePerKg` is the variable passed into `calculateTotal`. I used `int` for money so there are no decimal rounding errors.
- Every stall setting is a `const`, for example `const int discountPercent = 10;`, because the prices do not change while the program runs. To change the shop I only edit these lines at the top.
- Inside functions I use normal variables such as `int soldKg` and `int panelCost` in `main`, and `int discountAmount` in `applyDiscount`.

## How conditionals are used
- `applyDiscount(int total, int kg)` uses an `if`. If `kg >= discountFromKg` (10), it takes `discountPercent` (10%) off the total using `~/` so the answer stays in whole shillings. Otherwise it returns the total unchanged.
- `marketAdvice(int total)` uses `if / else if / else`: 3000 or more gives "Great day!", 1500 or more gives "Fair day.", and anything lower gives "Slow day. Try the evening crowd."

## How loops are used
- The price list in `main` uses a `for` loop (`for (int weight = 1; weight <= 12; weight++)`) to print the discounted price for 1 kg to 12 kg.
- The solar panel saving in `main` uses a `while` loop. It adds `weeklySaving` to `saved` and does `weeks++` until `saved` reaches `panelCost`.

## How functions are used
| Function | Parameters | Returns |
|---|---|---|
| `printStallCard` | named: required `owner`, `stall`, `town`; optional `phone` (default 'Not available') | nothing (`void`), prints the card |
| `_cardLine` | `String text` | `String`: one padded card line |
| `calculateTotal` | `int kg, int pricePerKg` | `int`: price with no discount |
| `applyDiscount` | `int total, int kg` | `int`: price after the 10 kg discount |
| `marketAdvice` | `int total` | `String`: advice for the day |
| `main` | none | nothing, runs every task |

## The surprise in the data
The discount starts at 10 kg and takes 10% off, so 10 kg costs KES 2250, exactly the same as 9 kg. The customer gets 1 kg free, but nobody has a reason to buy exactly 9 kg. To change this I would edit `discountFromKg` or `discountPercent` at the top of the file.

## How I changed the program for a stall in my own community
(Write this in your own words. Say which stall you chose, what product and prices you used, and which `const` lines and text you changed. Example: "I changed the `printStallCard` call and `pricePerKg` to ...".)

## Challenges and how I solved them
(Write your own. Examples: getting `padLeft` to line up the price list, using `~/` for whole-number division, or deciding when the discount should start.)
