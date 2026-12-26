MY FINANCE — VERSION 1.0 (BROWSER PROTOTYPE)

WHAT'S INCLUDED
- Dashboard without a Total Income card.
- Separate My Money, Sister's Money and Other Money source wallets.
- Bank and cash account balances shown separately.
- Income and expense entry forms.
- Split-source expense allocation.
- Expenses paid on behalf of Sister/Other create an amount to recover.
- Reimbursement received is not counted as new income.
- Daily activity date filter and daily notes.
- Bills, partial payments and due-date status (2-day reminder window).
- Events with budget and linked actual expenses.
- Monthly report with Total Income and Total Expenses (Total Income appears here only).
- Print / Save as PDF, CSV export and JSON backup/restore.
- Responsive desktop and mobile layout.

HOW TO RUN
1. Extract the ZIP file to a folder.
2. Open index.html in a modern browser (Chrome or Edge recommended).
3. Add your bank account(s) and cash wallet(s) under Wallets & Accounts.
4. For each account, split its opening balance into My Money, Sister's Money and Other Money. The app adds these amounts to calculate the account total.
5. Add money received, then add expenses with the correct wallet and account allocation.
6. For an expense paid from your own wallet on behalf of your sister, set Expense for = Sister / household expense and fund it from My Money. The app tracks the amount to recover and displays the outstanding Sister advance as a negative amount in Reimbursements.
7. Use Reports to select a month and choose Download / Print PDF. In the print dialog, select Save as PDF.

IMPORTANT LIMITATIONS
- Version 1 saves data only in the browser's local storage on this device/browser profile. It is not connected to Supabase, has no cloud sync and does not yet provide multi-device access or server-side authentication.
- Export a JSON backup regularly. Clearing browser data may remove the saved records.
- The interface uses an English-first layout. Sinhala labels and full localization can be added in a later iteration.
- The current implementation is a working prototype for agreeing the workflow and testing the calculations. Before using it as the sole record for real finances, test it with sample data and confirm the opening balances and ledger results.
