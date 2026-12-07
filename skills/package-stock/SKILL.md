---
name: package-stock
description: Use when the package engineer asks whether the package's needs are already in stock, to check Sage stock before buying, reuse stock from another project, or says "stock", "réemploi", "à commander" or "step 4". Writes stock.csv and stock.json in the package folder with a verdict per line - reuse, check or order.
---

# Package stock check (agent #04)

Folder: `<project folder>/package/<package-slug>/`. Needs are the lines of `codes.csv`, so run
`package-codes` first if it is missing or out of date.

## What you do

1. Ask once whether they have a Sage stock export (CSV). With one:

   ```
   python -m bim_bench.package.stock <folder> --export <their export.csv> [--package-code PWP-A]
   ```

   The export needs the columns `article_code, description, unit, qty, zone, status, lot,
   package_code, project, unit_value`, comma or semicolon separated, decimal point or comma.
   Without one, run the same command without `--export`: it writes an invented export,
   `sage-stock-standin.csv`, beside the result.
2. Report the verdict counts and the reuse value printed, then the `check` lines with their reason
   (short quantity, another unit, or zone Q quarantine) and the `order` lines.

A need is matched by article code first, then by description and unit. `reuse` means S/R stock in
the same unit covers the need; `check` means stock was found but is short, in another unit, or in
quarantine; `order` means nothing was found.

## Never

- Without the client's export, every project, quantity and price in the result is invented. Say so
  in the first sentence every time, and name it "stand-in". `stock.json` carries `stand_in: true`
  until a real export is passed.
- Never invent a price: an article nobody stocks has an empty `new_value`.
- Never decide a transfer between projects (the PM agrees), never claim the stock is in good
  condition (a storekeeper inspects), and never create the transfer in Sage.

## After an edit

When the engineer changes `need_qty`, `available_qty`, `zone` or `unit_value`, `recompute(rows)`
gives the verdict and the values again.

When this step is made, suggest the next one from `workflow.json` the way the package-inputs skill says, and act only on a yes.
