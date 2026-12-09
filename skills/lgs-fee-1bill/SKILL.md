---
name: lgs-fee-1bill
description: Get the monthly LGS Johar Town school-fee 1Bill numbers for Rashid's sons from the LGS fee portal, without opening voucher PDFs, so he can pay them in his bank app. Use when Rashid asks for the boys' fee 1Bill numbers, or as part of the monthly payments run on the 1st.
---

# LGS fee 1Bill numbers

LGS Johar Town issues one fee voucher per student per month. Every voucher has a new 1Bill number, which Rashid enters in the Meezan app to pay. You can build the 1Bill number from the portal's Bill # without opening the voucher PDF.

## Private references (not in this repo)

Student registration numbers and the per-student 1Bill prefixes are kept in OneDrive:
`Tax Returns/Household Payments/lgs-fee-refs.md` (office PC: `D:\OneDrive\Tax Returns\Household Payments\lgs-fee-refs.md`).
Read that file first. The parent CNIC needed at login is never stored anywhere. Rashid types it himself at sign-in.

## Steps

1. Open https://lgsjt.school/fee/student_view.php in a browser that Rashid can see and use. If it shows the Student Login page, enter the student's registration number. Then ask Rashid to type the CNIC and click Login. Never type, store or repeat the CNIC, even if he pastes it into the chat.
2. Read the page text (no PDFs). The table lists Bill #, Month, Amount, Due Date and Status for every voucher.
3. Take every row with Status = Unpaid, not only the current month. Older unpaid rows (for example small one-off charges) must be reported too.
4. Build each 1Bill number as `<student prefix><Bill #>`, using the prefix from the refs file. Example format: prefix `10030008xx` + Bill # `1026xxxxxxxx` gives a 22-digit 1Bill number.
5. If more than one future month is already issued, record them all, so later months need no login until they are used up.
6. Log out (`Logout` link), then repeat for the next student.
7. Report a table per student: month, Bill #, 1Bill number, amount (PKR), due date. Tell Rashid to check that the Meezan app shows the student's name and the amount before he pays.
8. Save the unpaid vouchers to the refs file (section "Saved unpaid vouchers"), then remove them once they have been paid.

## Checks

- If a new Bill # format appears, or Meezan rejects a built number, confirm the prefix against the student's last paid 1Bill receipt (HBL or Meezan payment alert, "Consumer ID") and update the refs file.
- Never make the payment. Rashid pays in the Meezan app.

## History

- 2026-12-01: method set up with Rashid (Claude). Prefix rule verified against the October 2026 1Bill receipts.
