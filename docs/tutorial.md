# ExpenseAnalyzer: a guide for new users

ExpenseAnalyzer connects to your bank and sorts your spending into categories automatically, without any typing on your part.
It shows where your money goes, what comes in, and how it changes over time. This guide covers everything the iPhone app does.

> All the pictures use made-up demo data. Your own screens will show your own merchants and amounts.

**Contents**

1. [Create your account](#1-create-your-account)
2. [Connect your bank](#2-connect-your-bank)
3. [Summary: where your money goes](#3-summary-where-your-money-goes)
4. [Drilling down: group, category, merchant, transaction](#4-drilling-down-group--category--merchant--transaction)
5. [Transactions and search](#5-transactions-and-search)
6. [Looking at and fixing a transaction](#6-looking-at-and-fixing-a-transaction)
7. [Refunds](#7-refunds)
8. [Interac e-Transfers](#8-interac-e-transfers)
9. [Income](#9-income)
10. [Statistics](#10-statistics)
11. [Trash](#11-trash)
12. [The Sync menu](#12-the-sync-menu)
13. [Good to know](#13-good-to-know)

---

## 1. Create your account

<img src="tutorial/sign-in.png" width="260" alt="Sign-in screen"> <img src="tutorial/create-account.png" width="260" alt="Create an account">

1. Open the app and tap **Create Account**.
2. Enter your email and a password twice, then tap **Create Account**.
3. Open the verification email and tap the link in it.
4. Back in the app, sign in with your email and password.

Forgot your password? Tap **Forgot Password?** to get a reset email.
Your data belongs to your account, and nobody else who uses the app can see it.

You can ignore **Server** and **Use an existing token**. They're only for people who used the app before email accounts existed.

## 2. Connect your bank

<img src="tutorial/sync-menu.png" width="260" alt="Sync menu">

1. Tap the cloud button at the top right of any tab to open the **Sync** menu.
2. Tap **Connect a Bank…**. Your bank's secure sign-in page opens, provided by Plaid.
3. Pick your bank, sign in and choose the accounts to share.
4. Close the page. The app asks the bank for up to two years of past transactions. Some banks provide less.

The first import can take a few minutes. The server reads every transaction and sorts it into a category.
It also identifies the merchant, the location and whether you paid online or in person. After that, new transactions arrive on their own.
You can connect more than one bank by repeating the steps.

## 3. Summary: where your money goes

<img src="tutorial/summary-map.png" width="260" alt="Summary with the map"> <img src="tutorial/summary-bubbles.png" width="260" alt="Summary with bubbles">

The **Summary** tab shows all your spending at once. Each colour is a **group**, such as Housing & home or Food & drink, and each tile inside it is a **category**.
The bigger the tile, the more you spent there. Use **Map / Bubbles** to switch between two pictures of the same numbers.
Below the picture, each group has its total, its share of your spending and the number of transactions.

**Zoom in.** Pinch the map with two fingers to read the small tiles, and tap the arrows button to zoom back out. Tap any tile or bubble to open it.

<img src="tutorial/summary-zoomed.png" width="260" alt="Zoomed map">

**Filter.** The bar at the top chooses what is counted:

- **Account:** all accounts, your credit card only, or your bank account (debit) only.
- **Dates:** all dates, one year, one month, or a **custom range…** with a start and end date.

<img src="tutorial/filter-dates.png" width="260" alt="Date filter"> <img src="tutorial/filter-account.png" width="260" alt="Account filter"> <img src="tutorial/summary-filtered.png" width="260" alt="Filtered summary">

**Hide what you don't want counted.** Swipe a group to the left and tap **Hide**. Use the eye button at the top to choose which categories are shown.
A hidden category is left out of the totals and pictures, but nothing is deleted. Tick it again to bring it back.

<img src="tutorial/summary-hide.png" width="260" alt="Swipe to hide"> <img src="tutorial/shown-categories.png" width="260" alt="Shown categories menu">

## 4. Drilling down: group → category → merchant → transaction

Tap a group to see its categories as bubbles. Then tap a category to see its merchants, and a merchant to see each of its transactions.

<img src="tutorial/group.png" width="260" alt="A group"> <img src="tutorial/category.png" width="260" alt="A category's merchants"> <img src="tutorial/merchant.png" width="260" alt="A merchant's transactions">

- **All** at the top of each list shows everything at that level together.
- Each list of transactions shows the newest first. Tap the arrows button to sort by **Largest first**, **Oldest first** or **By merchant**.
- Swipe a transaction to the left to move it to the **Trash**.
- The search bar on every screen searches only what that screen contains. See [search](#5-transactions-and-search).

<img src="tutorial/sort.png" width="260" alt="Sort menu">

**Statistics for anything.** The chart button at the top right opens statistics for the group, category or merchant you're looking at:

- monthly spending, with the total, monthly average and peak month;
- the day of the week you spend on;
- the size of your transactions;
- the running total;
- month-over-month and year-over-year changes;
- the time between payments.

<img src="tutorial/merchant-stats-1.png" width="260" alt="Merchant statistics"> <img src="tutorial/merchant-stats-2.png" width="260" alt="More merchant statistics"> <img src="tutorial/merchant-stats-3.png" width="260" alt="Even more merchant statistics">

## 5. Transactions and search

<img src="tutorial/transactions-tab.png" width="260" alt="Transactions tab">

The **Transactions** tab lists every category under its group. Tap **All transactions** for one long list, or a category to open it.
It has the same account and date filters as the Summary.

**Search** finds what you typed and shows exactly what matched:

| You type | You get |
| --- | --- |
| A category name, like `Supermarkets` | That **category** |
| A merchant's name, like `Luna` | That **merchant**, with its category underneath |
| Words from the bank's description, like `MAPLE MARKET 3` | The **transaction** itself |

<img src="tutorial/search-category.png" width="260" alt="Search finds a category"> <img src="tutorial/search-merchant.png" width="260" alt="Search finds a merchant"> <img src="tutorial/search-transaction.png" width="260" alt="Search finds a transaction">

A search inside a category or merchant only looks there. For example, searching inside Supermarkets never shows a restaurant.

## 6. Looking at and fixing a transaction

<img src="tutorial/detail.png" width="260" alt="Transaction details"> <img src="tutorial/detail-category.png" width="260" alt="Choosing a category"> <img src="tutorial/detail-bottom.png" width="260" alt="Details, phone and website">

Tap any transaction to see:

- its amount, date and account (credit or debit);
- what it was;
- the bank's original description, whether it was paid **online** or **in person**, the place, and the merchant's phone number and website when they're known. Tap the number to call, or the website to open it.

A **Pending** badge means the bank hasn't posted the transaction yet, so its amount or wording can still change.

**Wrong category?** Pick the right **Group**, then the **Category**. The merchant's other transactions in the same category move with it, so you only fix a merchant once.
If none of the categories fits, tap **New Category…** to create your own.

**Notes.** Write anything in **Add a note** and tap **Save Note**.

**Move to Trash** takes the transaction out of every total. See [Trash](#11-trash).

## 7. Refunds

<img src="tutorial/refund.png" width="260" alt="A refund">

When a store pays you back, the refund appears in green with the store's transactions, and it is **subtracted** from what you spent there.
In the picture, a $137.98 purchase was returned a week later, so Simons counts only the $90.18 one.
Refunds are never counted as income.

## 8. Interac e-Transfers

<img src="tutorial/transfers.png" width="260" alt="Transfers to people"> <img src="tutorial/transfer-detail.png" width="260" alt="A received e-Transfer">

E-Transfers are under **Cash, transfers & unidentified → Transfers to people**:

- **Money you send** counts as spending.
- **Money you receive** shows in green and is **subtracted**. If a friend pays you back for dinner, it cancels out your share instead of looking like income.

That is why a person can have a negative total. Above, you received more from Alex Martin than you sent them.

**When e-Transfers really are income** (rent from a roommate, or a client who pays you by e-Transfer), open one of their transfers and turn on **Count as income**.
From then on, every payment from that person counts as income instead of being subtracted. Turn it off to undo.

## 9. Income

<img src="tutorial/income.png" width="260" alt="Income tab"> <img src="tutorial/income-official.png" width="260" alt="Marking an official source">

The **Income** tab shows money coming in, grouped by who paid you: your employer, government payments, and so on. It has the same filters as the other tabs.

**Possible regular income.** The app looks for people who send you money regularly. They must send steady amounts on a weekly, every-two-weeks, twice-a-month or monthly schedule, and you must rarely send them money back.
It suggests them at the top, with the number of payments, how often they come and the usual amount. Tap **Count as income** if it's right. If not, ignore the suggestion and nothing changes.

**Official sources ⭐.** Swipe a source to the left and tap **Official** to star it. E-Transfers from an official source always count as income. Swipe again and tap **Unmark** to undo.

Tap a source, then the chart button, to see each payment, the total, the average and the largest payment, plus the time between payments.

<img src="tutorial/income-stats.png" width="260" alt="Income statistics">

## 10. Statistics

<img src="tutorial/statistics-1.png" width="260" alt="Overview"> <img src="tutorial/statistics-2.png" width="260" alt="Monthly trend"> <img src="tutorial/statistics-3.png" width="260" alt="Selected period">

<img src="tutorial/statistics-4.png" width="260" alt="Category breakdown"> <img src="tutorial/statistics-5.png" width="260" alt="Top merchants and AI analysis">

The **Statistics** tab gives the big picture, from top to bottom:

- **All-Time Overview:** total spent, months covered, the monthly average, the biggest expense, the top category, and the share spent online compared with in person. **Detailed Statistics** opens the full charts for all your spending.
- **Monthly Spending Trend:** a bar for each month, with how much each month went up ▲ or down ▼ compared with the previous one.
- **Selected Period:** choose **From** and **To** dates to see the total, number of transactions, average and biggest expense for that period.
- **Category Breakdown:** pick a category to see its totals, average, largest and smallest transactions, its top merchants, and a month-by-month chart.
- **AI Spending Analysis:** a short written summary of your habits and what is changing.

## 11. Trash

<img src="tutorial/trash.png" width="260" alt="Trash">

Transactions you move to the trash are left out of every total and chart, which is handy for duplicates or anything that isn't really spending.
They're never deleted. Swipe one to the left and tap **Restore**, or open it and tap **Restore**, to bring it back.

## 12. The Sync menu

The cloud button at the top right of every tab shows:

- when your data was last **updated**, and when the bank was last **checked**;
- the banks you've connected;
- how many of your changes are **waiting to be sent**, if you made changes without an internet connection. They are sent automatically when you're back online.

It also has these actions:

- **Refresh:** get the latest now. You can also pull down on any list.
- **Connect a Bank…:** add another bank.
- **Link Email Sign-In…:** only shown to people who still sign in with an old token.
- **Sign Out:** your data stays safe on the server. Sign back in with your email to see it again.

## 13. Good to know

- **Everything stays in sync.** Your changes go to the server, so the app shows the same data after you sign out, delete it or use another iPhone.
- **Your bank password is never stored by the app.** Banks are connected through Plaid, which banking apps use widely, and the app only ever gets a read-only view of your transactions.
- **Colours:** amounts in orange are money out, and amounts in green are money in (income, refunds and e-Transfers you received).
- **Totals look off?** Check the filters at the top, hidden categories (the eye button on Summary) and the Trash.

---

<sub>For maintainers: the pictures come from made-up data and are retaken with `ios/make_tutorial_screenshots.sh`. That script runs `ExpenseAnalyzerUITests/TutorialScreenshots.swift` in the simulator and writes to `docs/tutorial/`.</sub>
