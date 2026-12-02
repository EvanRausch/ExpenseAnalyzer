# BudgetTracker

A personal budget tracking application.


# One-time setup — registers the service with macOS and starts it immediately
./service.sh install

# Check it's running
./service.sh status

# Watch live output
./service.sh logs

# Remove the service entirely
./service.sh uninstall
## Setup

### Environment Setup

1. Create the conda environment:
   ```bash
   conda env create -f environment.yml
   ```

2. Activate the environment:
   ```bash
   conda activate budgettracker
   ```

### Development

To run tests:
```bash
pytest
```

To format code:
```bash
black .
```

To lint code:
```bash
flake8 .
```

### Server

The iPhone app talks to the server in `server/`, which syncs the bank through Plaid and keeps each person's data in a database.
If AI enrichment fails after a bank download, the downloaded transactions still appear with
their bank descriptions. The sync error remains visible, and unclassified rows are retried on
the next sync.

```bash
python -m server.cli serve          # run it locally on http://127.0.0.1:8000 (file database)
./deploy/cloud.sh deploy            # build and publish it on Google Cloud Run (see ./deploy/cloud.sh)
```

Only `server/`, the shared parts of `src/` and the `Dockerfile` are uploaded; `.gcloudignore` keeps `data/` and `.env` on this computer.

### iPhone spending summary

New to the app? The illustrated [tutorial](docs/tutorial.md) walks through every feature. Retake its
pictures with `ios/make_tutorial_screenshots.sh` (made-up data; reinstalls the app in the simulator).

The main Summary screen lets you switch between Map and Bubbles. Open a spending group to see
its categories as bubbles, and tap a category bubble to see its merchants.

The Transactions tab and its group, category, and merchant screens have a search bar at the
top. Results show matching category names, merchants, or individual transactions directly:
searching a merchant's name shows that merchant, not just its containing category. Matches in
bank descriptions, summaries, or notes show individual transactions, newest first, unless the
category or merchant name already matches. Search stays within the current screen's
transactions and date/account filters. Each screen has its own query; clearing it restores
that screen's full list.

Incoming money is never counted as an expense. The data stores outgoing amounts as positive and
incoming amounts as negative (the opposite of the signs shown in the app). Money coming back from
a merchant you have also paid (full or partial refunds) is a refund: it stays listed with that
merchant's transactions as "+" and is subtracted from the merchant, category and overall
spending totals on the iPhone, instead of counting as income. Money from people (e-Transfers)
is never treated as a refund. The Mac app leaves refunds out of both spending and income.

Interac e-Transfers received from people are not income either: they are listed under
"Transfers to people" as "+" amounts and subtracted from that category and from the person's
total. To count someone's e-Transfers (or any incoming money) as income, open one of their
transactions and turn on **Count as income**, which marks the sender as an official income
source (also available by swiping in the Income tab). Official sources are always income.
The Income tab may suggest a sender when at least three recent transfers have regular weekly,
biweekly, semimonthly, or monthly timing, amounts within 20% of one another, and little money
sent back to that sender. Suggestions are only prompts; they never change a source to income
without choosing **Count as income**.

### iPhone email accounts

Enable Email/Password in Firebase Authentication and register the iOS bundle ID
`EvanRL.ExpenseAnalyzer`. Put the downloaded `GoogleService-Info.plist` in
`ios/ExpenseAnalyzer/`; it is ignored by Git and must be obtained separately on each
development machine. Set `FIREBASE_PROJECT_ID` on the server to the same Firebase project ID;
`deploy/cloud.sh` configures the project's current value.

Existing users should stay signed in with their existing token and choose **Sync → Link Email
Sign-In** before signing out. After creating a Firebase account, verify its email, then sign in
and link it. Creating an email account from the sign-in screen instead creates a separate, empty
ExpenseAnalyzer account. Linking does not revoke existing token logins; those tokens remain valid.
Firebase ID tokens are short-lived and refreshed by the app. Password reset and email verification
are sent by Firebase. The server requires access to Google's public Firebase signing keys.

## Project Structure

```
BudgetTracker/
├── src/              # Source code
├── server/           # API the iPhone app uses (FastAPI); Dockerfile at the root builds it
├── deploy/           # cloud.sh: put the server on Google Cloud
├── ios/              # iPhone app (open ios/ExpenseAnalyzer.xcodeproj in Xcode)
├── tests/            # Unit tests
├── data/             # Data files
├── docs/             # Documentation
├── environment.yml   # Conda environment specification
├── .gitignore        # Git ignore file
└── README.md         # This file
```
