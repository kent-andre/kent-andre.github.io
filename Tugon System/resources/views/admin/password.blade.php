<!DOCTYPE html>
<html lang="en">
<head>
  @include('partials.favicon')
  <meta charset="UTF-8">
  <title>Change Password - Tugon Admin</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link href="{{ asset('vendor/bootstrap/bootstrap.min.css') }}" rel="stylesheet">
  <link href="{{ asset('vendor/tabler-icons/tabler-icons.min.css') }}" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Host+Grotesk:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  <style>
    :root {
      --ref-blue: #007F94; --ref-navy-text: #13292F; --ref-gray-text: #6A7476;
      --ref-bg: #F5F6FA; --ref-border: #E2E8E9; --ref-red: #D64545;
    }
    body { font-family: 'Host Grotesk', 'Segoe UI', Arial, sans-serif; color: var(--ref-navy-text); background: var(--ref-bg); margin: 0; }

    .admin-layout { display: flex; min-height: 100vh; }
    .admin-sidebar { width: 250px; background: #13292F; padding: 24px 18px; flex-shrink: 0; }
    .admin-sidebar .brand { display: flex; align-items: center; gap: 10px; margin-bottom: 30px; padding: 0 6px; }
    .admin-sidebar .brand-logo-lg { width: 34px; height: 34px; border-radius: 50%; background: var(--ref-blue); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 13px; }
    .admin-sidebar .brand-name { color: #fff; font-size: 15px; font-weight: 700; }
    .sidebar-label { font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #6D8891; padding: 10px 12px 6px; }
    .sidebar-link { display: flex; align-items: center; gap: 10px; color: #BACFD6; text-decoration: none; padding: 10px 12px; border-radius: 8px; font-size: 14px; margin-bottom: 2px; }
    .sidebar-link i { font-size: 17px; }
    .sidebar-link:hover { background: rgba(255,255,255,0.06); color: #fff; }
    .sidebar-link.active { background: var(--ref-blue); color: #fff; }

    .admin-main { flex: 1; padding: 28px 36px; min-width: 0; }
    .admin-topbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 22px; }
    .admin-topbar h4 { font-weight: 800; margin: 0; }
    .admin-avatar { width: 34px; height: 34px; border-radius: 50%; background: var(--ref-blue); color: #fff; display: flex; align-items: center; justify-content: center; font-size: 13px; }

    /* Change password card */
    .pw-wrap { max-width: 900px; margin: 0 auto; }
    .pw-wrap .alert { border-radius: 10px; font-size: 14px; }
    .pw-card { background: #fff; border: 1px solid var(--ref-border); border-radius: 16px; overflow: hidden; margin: 0;
               box-shadow: 0 1px 2px rgba(19,41,47,.04), 0 10px 28px rgba(19,41,47,.06); }
    .pw-head { display: flex; align-items: center; gap: 14px; padding: 22px 28px; border-bottom: 1px solid var(--ref-border); }
    .pw-head .ico { width: 44px; height: 44px; border-radius: 12px; background: #E3F3F6; color: var(--ref-blue); display: flex; align-items: center; justify-content: center; font-size: 22px; flex-shrink: 0; }
    .pw-head h5 { margin: 0; font-size: 17px; font-weight: 700; }
    .pw-head p { margin: 2px 0 0; font-size: 13px; color: var(--ref-gray-text); }

    .pw-grid { display: grid; grid-template-columns: minmax(0, 1fr) 340px; }
    .pw-fields { padding: 26px 28px; display: flex; flex-direction: column; gap: 20px; }
    .pw-field label { display: block; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
    .pw-input { position: relative; }
    .pw-input input { width: 100%; height: 46px; padding: 0 46px 0 14px; border: 1px solid #C4D2D6; border-radius: 10px; font-size: 15px; background: #fff; color: var(--ref-navy-text); }
    .pw-input input:focus { outline: none; border-color: var(--ref-blue); box-shadow: 0 0 0 3px rgba(0,127,148,.16); }
    .pw-eye { position: absolute; right: 6px; top: 50%; transform: translateY(-50%); width: 34px; height: 34px; border: 0; background: transparent; color: var(--ref-gray-text); border-radius: 8px; font-size: 18px; display: flex; align-items: center; justify-content: center; cursor: pointer; }
    .pw-eye:hover { background: #EEF3F4; color: var(--ref-navy-text); }
    .pw-help { font-size: 12.5px; color: var(--ref-gray-text); margin-top: 6px; }

    .pw-side { background: #F6F9FA; border-left: 1px solid var(--ref-border); padding: 26px 24px; }
    .pw-side h6 { display: flex; align-items: center; gap: 8px; margin: 0 0 14px; font-size: 13px; font-weight: 700; text-transform: uppercase; letter-spacing: .04em; color: var(--ref-navy-text); }
    .pw-side h6 i { font-size: 17px; color: var(--ref-blue); }
    .pw-side .pws { margin: 0; font-size: 13.5px; }
    .pw-side .pws-head { flex-direction: column; align-items: stretch; gap: 8px; margin-bottom: 16px; }
    .pw-side .pws-bar { width: 100%; }
    .pw-side .pws-bar span { height: 7px; }
    .pw-side .pws-list { grid-template-columns: 1fr; gap: 10px; }
    .pw-side .pws-hint { margin-top: 14px; }

    .pw-actions { display: flex; align-items: center; justify-content: flex-end; gap: 10px; padding: 16px 28px; border-top: 1px solid var(--ref-border); background: #fff; }
    .pw-actions .btn { height: 42px; padding: 0 20px; border-radius: 10px; font-size: 14.5px; font-weight: 600; display: inline-flex; align-items: center; gap: 8px; }
    .pw-actions .btn-cancel { background: #fff; border: 1px solid #C4D2D6; color: var(--ref-navy-text); }
    .pw-actions .btn-cancel:hover { background: #F3F7F8; }
    .pw-actions .btn-save { background: var(--ref-blue); border: 0; color: #fff; }
    .pw-actions .btn-save:hover { background: #006E7F; }
    .pw-actions .btn-save:disabled { opacity: .5; cursor: not-allowed; }

    @media (max-width: 900px) {
      .admin-main { padding: 20px 16px; }
      .pw-grid { grid-template-columns: 1fr; }
      .pw-side { border-left: 0; border-top: 1px solid var(--ref-border); }
      .pw-actions { flex-direction: column-reverse; align-items: stretch; }
      .pw-actions .btn { justify-content: center; }
    }
  </style>
</head>
<body>
  <div class="admin-layout">
    @include('partials.admin-sidebar')

    <div class="admin-main">
      <div class="admin-topbar">
        <h4>Change Password</h4>
        @include('partials.admin-user')
      </div>

      <div class="pw-wrap">
        @if (session('ok'))
          <div class="alert alert-success py-2">{{ session('ok') }}</div>
        @endif
        @if ($errors->any())
          <div class="alert alert-danger py-2">{{ $errors->first() }}</div>
        @endif

        <form method="POST" action="{{ url('/admin/password') }}" class="pw-card">
          @csrf
          <div class="pw-head">
            <div class="ico"><i class="ti ti-lock-password"></i></div>
            <div>
              <h5>Update your password</h5>
              <p>Choose a strong password that you do not use on any other site.</p>
            </div>
          </div>

          <div class="pw-grid">
            <div class="pw-fields">
              <div class="pw-field">
                <label for="current_password">Current password</label>
                <div class="pw-input">
                  <input type="password" id="current_password" name="current_password" required autocomplete="current-password">
                  <button type="button" class="pw-eye" data-target="current_password" aria-label="Show password"><i class="ti ti-eye"></i></button>
                </div>
              </div>

              <div class="pw-field">
                <label for="new_password">New password</label>
                <div class="pw-input">
                  <input type="password" id="new_password" name="password" minlength="8" required autocomplete="new-password">
                  <button type="button" class="pw-eye" data-target="new_password" aria-label="Show password"><i class="ti ti-eye"></i></button>
                </div>
                <div class="pw-help">Do not reuse a password from another site.</div>
              </div>

              <div class="pw-field">
                <label for="new_password_confirmation">Confirm new password</label>
                <div class="pw-input">
                  <input type="password" id="new_password_confirmation" name="password_confirmation" minlength="8" required autocomplete="new-password">
                  <button type="button" class="pw-eye" data-target="new_password_confirmation" aria-label="Show password"><i class="ti ti-eye"></i></button>
                </div>
              </div>
            </div>

            <aside class="pw-side">
              <h6><i class="ti ti-shield-check"></i> Password requirements</h6>
              @include('partials.password-strength', ['input' => 'new_password', 'confirm' => 'new_password_confirmation', 'personal' => [$me['name'] ?? '']])
            </aside>
          </div>

          <div class="pw-actions">
            <a href="{{ url('/admin/dashboard') }}" class="btn btn-cancel">Cancel</a>
            <button type="submit" class="btn btn-save"><i class="ti ti-check"></i> Change Password</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <script>
    document.querySelectorAll('.pw-eye').forEach(function (b) {
      b.addEventListener('click', function () {
        var i = document.getElementById(b.dataset.target);
        if (!i) return;
        var show = i.type === 'password';
        i.type = show ? 'text' : 'password';
        b.querySelector('i').className = show ? 'ti ti-eye-off' : 'ti ti-eye';
        b.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
      });
    });
  </script>

  <link href="{{ asset('css/pabarang.css') }}?v={{ @filemtime(public_path('css/pabarang.css')) }}" rel="stylesheet">
</body>
</html>
