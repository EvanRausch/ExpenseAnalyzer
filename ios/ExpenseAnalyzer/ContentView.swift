//
//  ContentView.swift
//  ExpenseAnalyzer
//
//  Created by Evan Rausch-Larouche on 2026-11-21.
//

import SwiftUI
import FirebaseAuth

struct ContentView: View {
    @Environment(DataStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        Group {
            if !store.isSignedIn {
                SignInScreen()
            } else if store.hasData {
                tabs
            } else if store.errorMessage != nil {
                trouble
            } else {
                ProgressView("Loading…")
            }
        }
        // Pick up what the server has while the app was in the background
        .task(id: scenePhase) {
            if scenePhase == .active { await store.reload() }
        }
    }

    private var tabs: some View {
        TabView {
            SummaryTab()
                .tabItem { Label("Summary", systemImage: "chart.pie") }
            TransactionsTab()
                .tabItem { Label("Transactions", systemImage: "list.bullet") }
            StatisticsTab()
                .tabItem { Label("Statistics", systemImage: "chart.bar") }
            IncomeTab()
                .tabItem { Label("Income", systemImage: "arrow.down.circle") }
            TrashTab()
                .tabItem { Label("Trash", systemImage: "trash") }
        }
    }

    private var trouble: some View {
        ContentUnavailableView {
            Label("Could Not Load", systemImage: "wifi.exclamationmark")
        } description: {
            Text(store.errorMessage ?? "")
        } actions: {
            Button("Try Again") {
                Task { await store.reload() }
            }
            .buttonStyle(.borderedProminent)
            Button("Sign Out") { store.signOut() }
        }
    }
}

struct SignInScreen: View {
    @Environment(DataStore.self) private var store
    @State private var token = ""
    @State private var server = ""
    @State private var showingServer = false
    @State private var showingToken = false
    @State private var working = false

    var body: some View {
        NavigationStack {
            Form {
                EmailAccountFields(server: server, linking: false)
                Section {
                    Text("Already use a token? Sign in with it first, then link your email from the Sync menu to keep your existing data.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Section {
                    DisclosureGroup("Server", isExpanded: $showingServer) {
                        TextField("https://…", text: $server)
                            .keyboardType(.URL)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                    }
                }
                Section {
                    DisclosureGroup("Use an existing token", isExpanded: $showingToken) {
                        SecureField("Sign-in token", text: $token)
                            .textContentType(.password)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .accessibilityIdentifier("token")
                        Button("Sign In with Token") { signIn() }
                            .disabled(token.trimmingCharacters(in: .whitespaces).isEmpty)
                        if working { ProgressView() }
                        if let error = store.errorMessage {
                            Text(error).foregroundStyle(.red)
                        }
                    }
                } footer: {
                    Text("Use a previous token to access an existing account and link an email sign-in.")
                }
            }
            .navigationTitle("Sign In")
            .onAppear { server = store.server.absoluteString }
        }
    }

    private func signIn() {
        guard let url = URL(string: server.trimmingCharacters(in: .whitespaces)),
            url.scheme != nil
        else { return }
        working = true
        Task {
            _ = await store.signIn(token: token, server: url)
            working = false
        }
    }
}

struct EmailAccountScreen: View {
    @Environment(DataStore.self) private var store

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text("Link an email sign-in to keep this account's transactions and banks.")
                }
                EmailAccountFields(server: store.server.absoluteString, linking: true)
            }
            .navigationTitle("Link Email Sign-In")
        }
    }
}

private struct EmailAccountFields: View {
    private enum Mode {
        case signIn, create, reset
    }

    @Environment(DataStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    let server: String
    let linking: Bool
    @State private var mode: Mode = .signIn
    @State private var email = ""
    @State private var password = ""
    @State private var confirmation = ""
    @State private var working = false
    @State private var canResend = false
    @State private var message: String?
    @State private var error: String?

    var body: some View {
        Section {
            TextField("Email", text: $email)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .accessibilityIdentifier("email")
            if mode != .reset {
                SecureField("Password", text: $password)
                    .textContentType(mode == .create ? .newPassword : .password)
                    .accessibilityIdentifier("password")
            }
            if mode == .create {
                SecureField("Confirm password", text: $confirmation)
                    .textContentType(.newPassword)
            }
            if let message {
                Text(message).foregroundStyle(.secondary)
            }
            if let error {
                Label(error, systemImage: "exclamationmark.triangle").foregroundStyle(.red)
            }
            if working {
                ProgressView()
            } else {
                Button(actionTitle) { Task { await submit() } }
                    .disabled(email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                        || (mode != .reset && password.isEmpty))
                if canResend {
                    Button("Resend Verification Email") { Task { await resendVerification() } }
                }
                if mode != .signIn {
                    Button("Back to Sign In") { changeMode(.signIn) }
                } else {
                    Button("Create Account") { changeMode(.create) }
                    Button("Forgot Password?") { changeMode(.reset) }
                }
            }
        } header: {
            Text(mode == .create ? "Create an account" : mode == .reset ? "Reset password" : "Email and password")
        } footer: {
            if linking {
                Text("If you've already created an email account, sign in with it here to link it.")
            }
        }
    }

    private var actionTitle: String {
        switch mode {
        case .signIn: linking ? "Sign In and Link" : "Sign In"
        case .create: "Create Account"
        case .reset: "Send Reset Email"
        }
    }

    private func changeMode(_ newMode: Mode) {
        mode = newMode
        message = nil
        error = nil
        canResend = false
    }

    @MainActor
    private func submit() async {
        working = true
        defer { working = false }
        error = nil
        message = nil
        let address = email.trimmingCharacters(in: .whitespacesAndNewlines)
        do {
            switch mode {
            case .create:
                guard password == confirmation else {
                    error = "Passwords do not match."
                    return
                }
                let result = try await Auth.auth().createUser(withEmail: address, password: password)
                canResend = true
                try await result.user.sendEmailVerification()
                try Auth.auth().signOut()
                canResend = false
                mode = .signIn
                password = ""
                confirmation = ""
                message = "Check your email to verify your address, then sign in here."
            case .reset:
                try await Auth.auth().sendPasswordReset(withEmail: address)
                message = "If an account exists for that email, a reset email will be sent."
            case .signIn:
                guard let url = URL(string: server.trimmingCharacters(in: .whitespacesAndNewlines)),
                    Server.permitsCredentials(url)
                else {
                    error = "Enter a secure HTTPS server address."
                    return
                }
                let result = try await Auth.auth().signIn(withEmail: address, password: password)
                try await result.user.reload()
                guard result.user.isEmailVerified else {
                    canResend = true
                    error = "Verify your email address before signing in."
                    return
                }
                canResend = false
                let identityToken = try await result.user.getIDToken(forcingRefresh: true)
                if await store.finishEmailSignIn(identityToken: identityToken, server: url, link: linking) {
                    if linking { dismiss() }
                } else {
                    error = store.errorMessage
                    try Auth.auth().signOut()
                }
            }
        } catch {
            self.error = error.localizedDescription
        }
    }

    @MainActor
    private func resendVerification() async {
        working = true
        defer { working = false }
        do {
            guard let user = Auth.auth().currentUser else {
                error = "Sign in again to resend the verification email."
                return
            }
            try await user.sendEmailVerification()
            try Auth.auth().signOut()
            canResend = false
            mode = .signIn
            message = "Check your email to verify your address, then sign in here."
            error = nil
        } catch {
            self.error = error.localizedDescription
        }
    }
}

#Preview {
    ContentView()
        .environment(DataStore())
}
