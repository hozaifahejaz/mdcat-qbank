package com.markhorprep.app.ui.auth

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.autofill.ContentType
import androidx.compose.ui.platform.LocalAutofillManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.size
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.withStyle
import com.markhorprep.app.ui.components.card
import androidx.compose.ui.unit.dp
import androidx.navigation.NavHostController
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import com.markhorprep.app.AppContainer
import com.markhorprep.app.data.GoogleSignIn
import com.markhorprep.app.ui.R
import com.markhorprep.app.ui.components.Field
import com.markhorprep.app.ui.components.LinkButton
import com.markhorprep.app.ui.components.Note
import com.markhorprep.app.ui.components.MainButton
import com.markhorprep.app.ui.reset
import com.markhorprep.app.ui.start.Logo
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.core.api.ApiError
import com.markhorprep.core.model.AuthConfig
import com.markhorprep.core.model.SignInResult

/* After any sign-in: load the account, keep offline rows only for it, then claim this phone. */
suspend fun afterSignIn(container: AppContainer, nav: NavHostController) {
    val user = runCatching { container.account.refresh() }.getOrNull()
    if (user == null) { nav.reset(R.SIGNIN); return }
    container.offline.claimFor(user.id)
    if (user.isFree) container.offline.wipePacks()
    nav.reset(R.GATE)
}

@Composable
fun AuthPage(title: String, subtitle: String? = null, onBack: (() -> Unit)? = null, content: @Composable () -> Unit) {
    val c = Ex.c
    Column(
        Modifier.fillMaxSize().imePadding().verticalScroll(rememberScrollState()).padding(horizontal = 24.dp, vertical = 28.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Column(Modifier.widthIn(max = 440.dp).fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            if (onBack != null) LinkButton("Back", onBack, color = c.muted)
            Logo(44)
            Spacer(Modifier.height(4.dp))
            Text(title, style = MaterialTheme.typography.headlineMedium, color = c.ink)
            if (subtitle != null) Text(subtitle, style = MaterialTheme.typography.bodyLarge, color = c.muted)
            Spacer(Modifier.height(4.dp))
            content()
        }
    }
}

/* The first page a signed-out student sees: the markhor, the headline, and the ways in at the bottom. */
@Composable
fun Welcome(buttons: @Composable ColumnScope.() -> Unit) {
    val c = Ex.c
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 24.dp).padding(top = 24.dp, bottom = 32.dp)) {
        Column(Modifier.fillMaxWidth().heightIn(min = 420.dp), verticalArrangement = Arrangement.Center) {
            Box(Modifier.size(88.dp).card(24.dp), contentAlignment = Alignment.Center) { Logo(54) }
            Spacer(Modifier.height(26.dp))
            Text(
                buildAnnotatedString { append("Practice smart.\n"); withStyle(SpanStyle(color = c.faint)) { append("Walk in ready.") } },
                style = MaterialTheme.typography.displaySmall, color = c.ink,
            )
            Spacer(Modifier.height(18.dp))
            Text("MDCAT, NUMS and AKU questions, every answer explained.", style = MaterialTheme.typography.bodyLarge, color = c.muted, modifier = Modifier.widthIn(max = 300.dp))
        }
        Spacer(Modifier.height(24.dp))
        Column(Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(12.dp), content = buttons)
    }
}

@Composable
private fun rememberAuthConfig(container: AppContainer): AuthConfig? {
    var cfg by remember { mutableStateOf<AuthConfig?>(null) }
    LaunchedEffect(Unit) { cfg = container.config.authConfig() }
    return cfg
}

/* "Continue with Google": the phone's own account picker, then the server checks the token Google gave us. Shown when
   the server has Google switched on and has told the app its client ID. Works for new and existing accounts alike. */
@Composable
private fun GoogleButton(container: AppContainer, nav: NavHostController, busy: Boolean, setBusy: (Boolean) -> Unit, onError: (String?) -> Unit, primary: Boolean = false) {
    val scope = rememberCoroutineScope()
    val context = LocalContext.current
    val webClientId = container.config.config.value?.google?.webClientId
    if (webClientId.isNullOrBlank()) return
    MainButton("Continue with Google", dark = primary, modifier = Modifier.fillMaxWidth().height(56.dp), busy = busy, onClick = {
        setBusy(true); onError(null)
        scope.launch {
            try {
                when (val r = GoogleSignIn.pick(context, webClientId)) {
                    is GoogleSignIn.Result.Token -> { container.account.google(r.idToken); afterSignIn(container, nav) }
                    GoogleSignIn.Result.Cancelled -> Unit
                    is GoogleSignIn.Result.Failed -> onError(r.message)
                }
            } catch (e: ApiError) { onError(e.message) } finally { setBusy(false) }
        }
    })
}

@Composable
fun SignInScreen(container: AppContainer, nav: NavHostController) {
    val scope = rememberCoroutineScope()
    val cfg = rememberAuthConfig(container)
    var email by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }
    var busy by remember { mutableStateOf(false) }
    var error by remember { mutableStateOf<String?>(null) }
    var unconfirmed by remember { mutableStateOf(false) }
    var info by remember { mutableStateOf<String?>(null) }
    val autofill = LocalAutofillManager.current
    var withEmail by remember { mutableStateOf(false) }
    val google = cfg?.google == true && !container.config.config.value?.google?.webClientId.isNullOrBlank()

    // First the welcome: the headline and the quick ways in. Email and password open on their own page.
    if (!withEmail && cfg != null) {
        Welcome {
            error?.let { Note(it, "bad") }
            if (google) GoogleButton(container, nav, busy, { busy = it }, { error = it }, primary = true)
            MainButton(if (google) "Use email instead" else "Sign in with email", { withEmail = true }, dark = !google, modifier = Modifier.fillMaxWidth().height(56.dp))
            if (cfg.phone) MainButton("Use phone number", { nav.navigate(R.PHONE) }, dark = false, modifier = Modifier.fillMaxWidth().height(56.dp))
            LinkButton("New here? Create an account", { nav.navigate(R.SIGNUP) }, modifier = Modifier.align(Alignment.CenterHorizontally))
            Text("By continuing you accept the Terms and Privacy Policy.", style = MaterialTheme.typography.bodySmall, color = Ex.c.muted, textAlign = TextAlign.Center, modifier = Modifier.fillMaxWidth())
        }
        return
    }

    AuthPage("Sign in", "Welcome back. Pick up where you left off.", onBack = if (cfg != null) ({ withEmail = false }) else null) {
        Field(email, { email = it }, "Email", keyboard = KeyboardType.Email, autofill = ContentType.Username + ContentType.EmailAddress)
        Field(password, { password = it }, "Password", password = true, autofill = ContentType.Password)
        error?.let { Note(it, "bad") }
        info?.let { Note(it, "good") }
        if (unconfirmed) LinkButton("Send the link again", {
            scope.launch {
                runCatching { container.account.resend(email) }
                    .onSuccess { info = "Check your email for a new link."; error = null; unconfirmed = false }
                    .onFailure { error = it.message }
            }
        })
        MainButton("Sign in", busy = busy, enabled = email.isNotBlank() && password.isNotEmpty(), modifier = Modifier.fillMaxWidth(), onClick = {
            busy = true; error = null; info = null; unconfirmed = false
            scope.launch {
                try {
                    container.account.signIn(email, password)
                    // Offer to save the password only once it has worked.
                    autofill?.commit()
                    afterSignIn(container, nav)
                } catch (e: ApiError) {
                    autofill?.cancel()
                    error = e.message
                    unconfirmed = e.code == "email_not_confirmed"
                } finally { busy = false }
            }
        })
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
            LinkButton("Create an account", { nav.navigate(R.SIGNUP) })
            if (cfg?.passwordReset == true) LinkButton("Forgot password?", { nav.navigate(R.FORGOT) }, color = Ex.c.muted)
        }
    }
}

@Composable
fun SignUpScreen(container: AppContainer, nav: NavHostController) {
    val scope = rememberCoroutineScope()
    var name by remember { mutableStateOf("") }
    var email by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }
    var busy by remember { mutableStateOf(false) }
    var error by remember { mutableStateOf<String?>(null) }
    var checkEmail by remember { mutableStateOf(false) }
    var info by remember { mutableStateOf<String?>(null) }
    val autofill = LocalAutofillManager.current

    if (checkEmail) {
        AuthPage("Check your email", "We sent a link to $email. Open it, then sign in here.") {
            info?.let { Note(it, "good") }
            error?.let { Note(it, "bad") }
            MainButton("Send it again", dark = false, busy = busy, modifier = Modifier.fillMaxWidth(), onClick = {
                busy = true
                scope.launch {
                    runCatching { container.account.resend(email) }
                        .onSuccess { info = "Sent. It can take a minute to arrive."; error = null }
                        .onFailure { error = it.message }
                    busy = false
                }
            })
            MainButton("Sign in", { nav.reset(R.SIGNIN) }, modifier = Modifier.fillMaxWidth())
        }
        return
    }

    AuthPage("Create your account", "Free to start. No card needed.", onBack = { nav.popBackStack() }) {
        Field(name, { name = it }, "Your name")
        Field(email, { email = it }, "Email", keyboard = KeyboardType.Email, autofill = ContentType.Username + ContentType.EmailAddress)
        Field(password, { password = it }, "Password (8 or more characters)", password = true, autofill = ContentType.NewPassword)
        error?.let { Note(it, "bad") }
        MainButton("Create account", busy = busy, enabled = name.isNotBlank() && email.isNotBlank() && password.length >= 8, modifier = Modifier.fillMaxWidth(), onClick = {
            busy = true; error = null
            scope.launch {
                try {
                    val r: SignInResult = container.account.signUp(name, email, password)
                    autofill?.commit()
                    if (r.status == "check_email") checkEmail = true else afterSignIn(container, nav)
                } catch (e: ApiError) { autofill?.cancel(); error = e.message } finally { busy = false }
            }
        })
        rememberAuthConfig(container)?.takeIf { it.google }?.let { GoogleButton(container, nav, busy, { busy = it }, { error = it }) }
        LinkButton("I already have an account", { nav.popBackStack() })
    }
}

@Composable
fun PhoneScreen(container: AppContainer, nav: NavHostController) {
    val scope = rememberCoroutineScope()
    var phone by remember { mutableStateOf("") }
    var sentTo by remember { mutableStateOf<String?>(null) }
    var code by remember { mutableStateOf("") }
    var name by remember { mutableStateOf("") }
    var busy by remember { mutableStateOf(false) }
    var error by remember { mutableStateOf<String?>(null) }
    var wait by remember { mutableIntStateOf(0) }

    LaunchedEffect(wait > 0) { while (wait > 0) { delay(1000); wait-- } }

    fun send() {
        busy = true; error = null
        scope.launch {
            try {
                val r = container.account.phoneStart(phone)
                sentTo = r.phone ?: phone
                wait = 55
            } catch (e: ApiError) { error = e.message } finally { busy = false }
        }
    }

    if (sentTo == null) {
        AuthPage("Use your phone", "We'll text you a 6-digit code.", onBack = { nav.popBackStack() }) {
            Field(phone, { phone = it }, "Mobile number (0300 1234567)", keyboard = KeyboardType.Phone)
            error?.let { Note(it, "bad") }
            MainButton("Send code", busy = busy, enabled = phone.count(Char::isDigit) >= 10, modifier = Modifier.fillMaxWidth(), onClick = ::send)
        }
    } else {
        AuthPage("Enter the code", "Sent to $sentTo.", onBack = { sentTo = null; code = "" }) {
            Field(code, { code = it.filter(Char::isDigit).take(6) }, "6-digit code", keyboard = KeyboardType.NumberPassword)
            Field(name, { name = it }, "Your name (new accounts)")
            error?.let { Note(it, "bad") }
            MainButton("Continue", busy = busy, enabled = code.length == 6, modifier = Modifier.fillMaxWidth(), onClick = {
                busy = true; error = null
                scope.launch {
                    try {
                        container.account.phoneVerify(sentTo!!, code, name.ifBlank { null })
                        afterSignIn(container, nav)
                    } catch (e: ApiError) { error = e.message } finally { busy = false }
                }
            })
            if (wait > 0) Text("Send a new code in ${wait}s", style = MaterialTheme.typography.bodySmall, color = Ex.c.muted)
            else LinkButton("Send a new code", ::send)
        }
    }
}

@Composable
fun ForgotScreen(container: AppContainer, nav: NavHostController) {
    val scope = rememberCoroutineScope()
    var email by remember { mutableStateOf("") }
    var busy by remember { mutableStateOf(false) }
    var error by remember { mutableStateOf<String?>(null) }
    var sent by remember { mutableStateOf(false) }
    AuthPage("Reset your password", "We'll email you a link. Open it to choose a new password, then sign in here.", onBack = { nav.popBackStack() }) {
        Field(email, { email = it }, "Email", keyboard = KeyboardType.Email)
        error?.let { Note(it, "bad") }
        if (sent) Note("If that email has an account, a link is on its way.", "good")
        MainButton("Send link", busy = busy, enabled = email.isNotBlank(), modifier = Modifier.fillMaxWidth(), onClick = {
            busy = true; error = null
            scope.launch {
                try { container.account.forgot(email); sent = true } catch (e: ApiError) { error = e.message } finally { busy = false }
            }
        })
    }
}
