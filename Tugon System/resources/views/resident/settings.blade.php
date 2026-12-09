@php
  $residentName  = session('resident.full_name', __('Resident'));
  $residentEmail = session('resident.email', '');
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
  @include('partials.resident-head', ['title' => __('Settings')])
  <style>
    .set-desc { font-size: 14px; color: var(--muted); margin: -4px 0 16px; }
    .themes { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 10px; }
    .theme-opt input { position: absolute; opacity: 0; pointer-events: none; }
    .theme-opt label { display: block; cursor: pointer; border: 1px solid var(--line-strong); border-radius: var(--radius); padding: 8px; font-size: 14px; font-weight: 600; }
    .theme-opt label:hover { border-color: var(--ink-2); }
    .theme-opt input:checked + label { border-color: var(--ink); box-shadow: inset 0 0 0 1px var(--ink); }
    .theme-opt input:focus-visible + label { outline: 2px solid var(--focus); outline-offset: 2px; }
    .preview { height: 64px; border-radius: 6px; margin-bottom: 8px; display: flex; overflow: hidden; border: 1px solid rgba(0,0,0,.08); }
    .preview .pv-side { width: 28%; }
    .preview .pv-body { flex: 1; padding: 10px; display: flex; flex-direction: column; gap: 6px; }
    .preview .pv-line { height: 6px; border-radius: 3px; }
    .pv-light .pv-side { background: #022227; } .pv-light .pv-body { background: #F6F6F3; } .pv-light .pv-line { background: #D2D1C8; }
    .pv-dark .pv-side { background: #031A1F; } .pv-dark .pv-body { background: #101313; } .pv-dark .pv-line { background: #394142; }
    .pv-system { background: linear-gradient(90deg, #022227 28%, #F6F6F3 28%, #F6F6F3 64%, #101313 64%); }
    .pv-line.short { width: 55%; }

    .lang-opt { display: flex; align-items: center; justify-content: center; min-height: 44px; border: 1px solid var(--line-strong); border-radius: var(--radius); font-size: 14px; font-weight: 600; color: var(--ink); text-decoration: none; }
    .lang-opt:hover { border-color: var(--ink-2); }
    .lang-opt[aria-current="true"] { border-color: var(--ink); box-shadow: inset 0 0 0 1px var(--ink); }
    .lang-opt:focus-visible { outline: 2px solid var(--focus); outline-offset: 2px; }

    .switch.form-switch { padding-left: 0; }
    .switch { display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; padding: 14px 0; }
    .switch + .switch { border-top: 1px solid var(--line); }
    .switch:first-of-type { padding-top: 0; }
    .switch:last-of-type { padding-bottom: 0; }
    .switch label { font-size: 15px; font-weight: 600; cursor: pointer; }
    .switch .hint { display: block; }
    .switch .form-check-input { width: 42px; height: 24px; margin: 2px 0 0; cursor: pointer; float: none; flex-shrink: 0; }
    @media (max-width: 575.98px) { .themes { grid-template-columns: 1fr 1fr 1fr; gap: 6px; } .theme-opt label { font-size: 13px; padding: 6px; } }
  </style>
</head>
<body>
  @include('partials.resident-sidebar')

  <main class="main">
    <div class="page page-narrow">
      <header class="page-head">
        <div><h1>{{ __('Settings') }}</h1></div>
      </header>

      <section class="panel">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-user"></i></span>{{ __('Account') }}</h2><a href="{{ url('/profile') }}">{{ __('View profile') }}</a></div>
        <div class="panel-pad">
          <dl class="summary">
            <div><dt>{{ __('Name') }}</dt><dd>{{ $residentName }}</dd></div>
            <div><dt>{{ __('Login email') }}</dt><dd>{{ $residentEmail }}</dd></div>
          </dl>
          <p class="hint mt-3 mb-0">{{ __('To change these, send a correction request from your profile.') }}</p>
        </div>
      </section>

      {{-- Same choices and route as the public site's switch (SetLocale::LOCALES) --}}
      <section class="panel" id="language">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-language"></i></span>{{ __('Language') }}</h2></div>
        <div class="panel-pad">
          <div class="themes" role="group" aria-label="{{ __('Language') }}">
            @foreach (\App\Http\Middleware\SetLocale::LOCALES as $code => $l)
              <a href="{{ route('lang.switch', $code) }}" lang="{{ $code }}" class="lang-opt" @if (app()->getLocale() === $code) aria-current="true" @endif>{{ $l['label'] }}</a>
            @endforeach
          </div>
        </div>
      </section>

      {{-- Appearance and accessibility are saved in this browser and applied by partials/resident-head. --}}
      <section class="panel">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-sun-moon"></i></span>{{ __('Appearance') }}</h2></div>
        <div class="panel-pad">
          <div class="themes" role="radiogroup" aria-label="{{ __('Theme') }}">
            <div class="theme-opt">
              <input type="radio" name="theme" id="themeLight" value="light">
              <label for="themeLight"><span class="preview pv-light" aria-hidden="true"><span class="pv-side"></span><span class="pv-body"><span class="pv-line"></span><span class="pv-line short"></span></span></span>{{ __('Light') }}</label>
            </div>
            <div class="theme-opt">
              <input type="radio" name="theme" id="themeDark" value="dark">
              <label for="themeDark"><span class="preview pv-dark" aria-hidden="true"><span class="pv-side"></span><span class="pv-body"><span class="pv-line"></span><span class="pv-line short"></span></span></span>{{ __('Dark') }}</label>
            </div>
            <div class="theme-opt">
              <input type="radio" name="theme" id="themeSystem" value="system">
              <label for="themeSystem"><span class="preview pv-system" aria-hidden="true"></span>{{ __('Match device') }}</label>
            </div>
          </div>
        </div>
      </section>

      <section class="panel">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-accessible"></i></span>{{ __('Accessibility') }}</h2></div>
        <div class="panel-pad">
          <div class="switch form-switch">
            <div><label for="largeTextToggle">{{ __('Larger text') }}</label><span class="hint">{{ __('Text and buttons about 15% bigger.') }}</span></div>
            <input class="form-check-input" type="checkbox" role="switch" id="largeTextToggle">
          </div>
          <div class="switch form-switch">
            <div><label for="reduceMotionToggle">{{ __('Reduce motion') }}</label><span class="hint">{{ __('Turns off animations and smooth scrolling.') }}</span></div>
            <input class="form-check-input" type="checkbox" role="switch" id="reduceMotionToggle">
          </div>
        </div>
      </section>

      {{-- Phone notifications: saved by Resident\PushSubscriptionController, sent by App\Jobs\SendResidentPush --}}
      @if (config('services.webpush.public_key'))
      <section class="panel" id="notifications">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-bell"></i></span>{{ __('Notifications') }}</h2></div>
        <div class="panel-pad">
          <div class="switch form-switch">
            <div><label for="pushToggle">{{ __('Phone notifications') }}</label><span class="hint">{{ __('Get a notification on this phone when your document request or report is updated.') }}</span></div>
            <input class="form-check-input" type="checkbox" role="switch" id="pushToggle" disabled>
          </div>
          <p class="hint mt-2 mb-0" id="pushHint" role="status"></p>
        </div>
      </section>
      @endif

      {{-- Saved by Resident\AccountController@updatePassword --}}
      <section class="panel" id="password">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-lock"></i></span>{{ __('Password') }}</h2></div>
        <div class="panel-pad">
          <p class="set-desc">{{ __('At least 8 characters with upper and lower case letters, a number and a symbol. You stay logged in on this device.') }}</p>

          @if (session('password_status'))
            <div class="notice notice-ok mb-3" role="status"><i class="ti ti-circle-check"></i><span>{{ session('password_status') }}</span></div>
          @endif
          @if ($errors->any())
            <div class="notice notice-danger mb-3" role="alert"><i class="ti ti-alert-circle"></i><span>{{ $errors->first() }}</span></div>
          @endif

          <form method="POST" action="{{ url('/settings/password') }}" id="pwForm">
            @csrf
            <div class="mb-3">
              <label for="current_password" class="form-label">{{ __('Current password') }}</label>
              <input type="password" class="form-control" id="current_password" name="current_password" required autocomplete="current-password">
            </div>
            <div class="mb-3">
              <label for="new_password" class="form-label">{{ __('New password') }}</label>
              <input type="password" class="form-control" id="new_password" name="password" minlength="8" required autocomplete="new-password">
            </div>
            <div class="mb-3">
              <label for="new_password_confirmation" class="form-label">{{ __('Confirm new password') }}</label>
              <input type="password" class="form-control" id="new_password_confirmation" name="password_confirmation" minlength="8" required autocomplete="new-password">
              <p id="pwMatch" class="d-none field-error">{{ __("The two new passwords don't match.") }}</p>
              @include('partials.password-strength', ['input' => 'new_password', 'confirm' => 'new_password_confirmation', 'personal' => [$residentName, $residentEmail]])
            </div>
            <div class="d-flex align-items-center gap-3 flex-wrap">
              <button type="submit" class="btn btn-primary" id="pwSave">{{ __('Update password') }}</button>
              <label class="hint d-inline-flex align-items-center gap-2" style="cursor:pointer;">
                <input type="checkbox" class="form-check-input m-0" id="pwShow"> {{ __('Show passwords') }}
              </label>
            </div>
          </form>
          <p class="hint mt-3 mb-0">{{ __('Forgot your current password? Log out and use') }} <a href="{{ url('/forgot-password') }}">{{ __('Forgot password') }}</a> {{ __('on the login page.') }}</p>
        </div>
      </section>

      <section class="panel">
        <div class="panel-head"><h2><span class="glyph c-blue"><i class="ti ti-lifebuoy"></i></span>{{ __('Help') }}</h2><a href="{{ url('/faq') }}">{{ __('Help & FAQ') }}</a></div>
        <div class="panel-pad">
          <dl class="summary">
            @if (config('pabarang.office_phone'))
              <div><dt>{{ __('Barangay office') }}</dt><dd><a href="tel:{{ preg_replace('/[^0-9+]/', '', config('pabarang.office_phone')) }}">{{ config('pabarang.office_phone') }}</a></dd></div>
            @endif
            @if (config('pabarang.office_email'))
              <div><dt>{{ __('Email') }}</dt><dd><a href="mailto:{{ config('pabarang.office_email') }}">{{ config('pabarang.office_email') }}</a></dd></div>
            @endif
            <div><dt>{{ __('Getting started') }}</dt><dd><a href="{{ url('/home?tour=1') }}"><i class="ti ti-route me-1"></i>{{ __('Replay the welcome tour') }}</a></dd></div>
          </dl>
        </div>
      </section>
    </div>
  </main>

  <script src="{{ asset('vendor/bootstrap/bootstrap.bundle.min.js') }}"></script>
  <script>
    (function () {
      var html = document.documentElement;
      function save(k, v) { try { localStorage.setItem(k, v); } catch (e) {} }
      function get(k) { try { return localStorage.getItem(k); } catch (e) { return null; } }

      // resident-head already applied the saved choices to <html>; match the controls to them.
      var large = document.getElementById('largeTextToggle');
      large.checked = html.classList.contains('large-text');
      large.addEventListener('change', function () {
        html.classList.toggle('large-text', this.checked);
        save('pabarang.largeText', this.checked ? '1' : '0');
      });

      var motion = document.getElementById('reduceMotionToggle');
      motion.checked = html.classList.contains('reduce-motion');
      motion.addEventListener('change', function () {
        html.classList.toggle('reduce-motion', this.checked);
        save('pabarang.reduceMotion', this.checked ? '1' : '0');
      });

      var current = get('pabarang.theme') || 'light';
      document.querySelectorAll('input[name="theme"]').forEach(function (r) {
        r.checked = r.value === current;
        r.addEventListener('change', function () {
          save('pabarang.theme', this.value);
          if (window.pbApplyTheme) window.pbApplyTheme(this.value);
        });
      });

      // Password: show/hide, and catch a mismatch before sending
      var pw = document.getElementById('new_password'), pw2 = document.getElementById('new_password_confirmation');
      document.getElementById('pwShow').addEventListener('change', function () {
        ['current_password', 'new_password', 'new_password_confirmation'].forEach(function (id) {
          document.getElementById(id).type = this.checked ? 'text' : 'password';
        }, this);
      });
      pw2.addEventListener('input', function () { document.getElementById('pwMatch').classList.add('d-none'); });
      document.getElementById('pwForm').addEventListener('submit', function (e) {
        if (pw.value !== pw2.value) {
          e.preventDefault();
          document.getElementById('pwMatch').classList.remove('d-none');
          pw2.focus();
          return;
        }
        var b = document.getElementById('pwSave');
        b.disabled = true; b.textContent = @js(__('Saving...'));
      });

      @if (config('services.webpush.public_key'))
      // Web Push switch. Needs https; on iPhone only once Tugon is added to the Home Screen.
      var push = document.getElementById('pushToggle');
      if (push) {
        var pushHint = document.getElementById('pushHint');
        var pushKey = @json(config('services.webpush.public_key'));
        var pushText = {
          unsupported: @js(__('This browser can\'t show notifications. On iPhone, add Tugon to your Home Screen first.')),
          blocked: @js(__('Notifications are blocked. Allow them for this site in your browser settings.')),
          on: @js(__('On for this phone.')),
          failed: @js(__('Couldn\'t change notifications. Check your connection and try again.')),
        };
        var pushHeaders = { 'Content-Type': 'application/json', 'X-CSRF-TOKEN': @json(csrf_token()), 'Accept': 'application/json' };
        var keyBytes = function (b64) {
          var s = atob((b64 + '='.repeat((4 - b64.length % 4) % 4)).replace(/-/g, '+').replace(/_/g, '/'));
          return Uint8Array.from(s, function (ch) { return ch.charCodeAt(0); });
        };

        if (!window.isSecureContext || !('serviceWorker' in navigator) || !('PushManager' in window) || !('Notification' in window)) {
          pushHint.textContent = pushText.unsupported;
        } else {
          navigator.serviceWorker.register(@json(asset('sw.js'))).then(function () { return navigator.serviceWorker.ready; }).then(function (reg) {
            reg.pushManager.getSubscription().then(function (sub) {
              push.checked = !!sub && Notification.permission === 'granted';
              push.disabled = Notification.permission === 'denied';
              pushHint.textContent = Notification.permission === 'denied' ? pushText.blocked : (push.checked ? pushText.on : '');
            });

            push.addEventListener('change', function () {
              var turnOn = push.checked;
              push.disabled = true;
              var work = turnOn
                ? Notification.requestPermission().then(function (perm) {
                    if (perm !== 'granted') { throw new Error('blocked'); }
                    return reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: keyBytes(pushKey) });
                  }).then(function (sub) {
                    return fetch(@json(route('resident.push.subscribe')), { method: 'POST', headers: pushHeaders, body: JSON.stringify(sub) });
                  })
                : reg.pushManager.getSubscription().then(function (sub) {
                    if (!sub) { return null; }
                    return fetch(@json(route('resident.push.unsubscribe')), { method: 'POST', headers: pushHeaders, body: JSON.stringify({ endpoint: sub.endpoint }) })
                      .then(function () { return sub.unsubscribe(); });
                  });

              work.then(function (res) {
                if (res && res.ok === false) { throw new Error('failed'); }
                pushHint.textContent = turnOn ? pushText.on : '';
              }).catch(function (e) {
                push.checked = !turnOn;
                pushHint.textContent = e.message === 'blocked' ? pushText.blocked : pushText.failed;
              }).then(function () {
                push.disabled = Notification.permission === 'denied';
              });
            });
          }).catch(function () { pushHint.textContent = pushText.unsupported; });
        }
      }
      @endif

      @if (session('password_status') || $errors->any())
        document.getElementById('password').scrollIntoView({ block: 'center' });
      @endif
    })();
  </script>
</body>
</html>
