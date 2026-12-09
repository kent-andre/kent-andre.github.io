@php
  // Data: Resident\PortalController@home. $stats counts this resident's own concerns.
  $upcomingJson = $upcoming->map->toCalendarArray(false)->values();
  $hour = (int) now()->format('G');
  $greeting = $hour < 12 ? __('Good morning') : ($hour < 18 ? __('Good afternoon') : __('Good evening'));
  $open = ($stats['pending'] ?? 0) + ($stats['progress'] ?? 0);
  $tagFor = ['pending' => 'pending', 'processing' => 'progress', 'progress' => 'progress', 'review' => 'review',
             'ready' => 'ready', 'completed' => 'resolved', 'resolved' => 'resolved', 'rejected' => 'rejected'];
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
  @include('partials.resident-head', ['title' => __('Home')])
  <script src="{{ asset('vendor/fullcalendar/index.global.min.js') }}"></script>
  <style>
    /* Navy header with the greeting and this resident's numbers */
    .hero { position: relative; overflow: hidden; background: var(--navy); color: #fff; border-radius: 14px; margin-bottom: 24px; }
    .hero-top { position: relative; display: flex; align-items: flex-end; justify-content: space-between; gap: 20px; flex-wrap: wrap; padding: 28px 28px 22px; }
    .hero-top > div:first-child { flex: 1 1 340px; min-width: 0; }
    .hero .eyebrow { font-size: 13px; font-weight: 600; color: #B5CBD0; margin-bottom: 4px; }
    .hero h1 { color: #fff; font-size: 2rem; font-weight: 800; margin: 0 0 6px; line-height: 1.15; letter-spacing: -0.022em; }
    .hero p { margin: 0; color: #D3DFE2; font-size: 15.5px; }
    .hero p a { color: #fff; font-weight: 600; }
    .hero .actions { display: flex; gap: 8px; flex-wrap: wrap; }
    .hero .btn-white { --bs-btn-bg: #fff; --bs-btn-border-color: #fff; --bs-btn-color: var(--navy); --bs-btn-hover-bg: #E4EDEE; --bs-btn-hover-border-color: #E4EDEE; --bs-btn-hover-color: var(--navy); --bs-btn-active-bg: #E4EDEE; --bs-btn-active-color: var(--navy); }
    .hero .btn-ghost { --bs-btn-bg: rgba(255,255,255,.08); --bs-btn-border-color: rgba(255,255,255,.22); --bs-btn-color: #fff; --bs-btn-hover-bg: rgba(255,255,255,.16); --bs-btn-hover-border-color: rgba(255,255,255,.3); --bs-btn-hover-color: #fff; --bs-btn-active-bg: rgba(255,255,255,.16); --bs-btn-active-color: #fff; }
    .greet { display: flex; align-items: center; gap: 18px; }
    .seal { width: 68px; height: 68px; border-radius: 50%; background: #fff; padding: 2px; flex-shrink: 0; box-shadow: 0 0 0 3px rgba(255,255,255,.18); }
    .seal img { width: 100%; height: 100%; border-radius: 50%; object-fit: cover; display: block; }
    .stats { position: relative; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); border-top: 1px solid rgba(255,255,255,.12); }
    .stat { padding: 16px 28px 14px; color: #fff; text-decoration: none; }
    .stat + .stat { border-left: 1px solid rgba(255,255,255,.12); }
    .stat:hover { background: rgba(255,255,255,.05); color: #fff; }
    .stat .n { font-size: 30px; font-weight: 800; letter-spacing: -0.02em; line-height: 1.1; font-variant-numeric: tabular-nums; }
    .stat .l { font-size: 13.5px; font-weight: 500; color: #B5CBD0; display: flex; align-items: center; gap: 7px; margin-top: 4px; }
    /* Status bar: each segment is as wide as its count */
    .statusbar { position: relative; display: flex; height: 6px; background: rgba(255,255,255,.1); }
    .statusbar span { transition: flex-grow .4s ease-out; }

    .home-grid {
      display: grid; grid-template-columns: minmax(0, 1fr) 340px; gap: 20px; align-items: start;
      grid-template-areas: "cal up" "news recent";
    }
    .a-cal { grid-area: cal; padding: 16px 20px 18px; }
    .a-up { grid-area: up; }
    .a-news { grid-area: news; }
    .a-recent { grid-area: recent; }
    .home-grid .panel + .panel { margin-top: 0; }
    .a-cal .legend { margin-top: 12px; }
    .a-recent .row-item { align-items: flex-start; }
    .a-recent .row-title { white-space: normal; overflow: visible; margin-top: 4px; }
    .fc .fc-daygrid-day-frame { min-height: 74px; }
    .fc .fc-toolbar.fc-header-toolbar { margin-bottom: 12px; }
    .news { display: flex; gap: 14px; padding: 14px 20px; color: inherit; text-decoration: none; }
    .news + .news { border-top: 1px solid var(--line); }
    .news:hover { background: var(--surface-2); color: inherit; }
    .news-title { font-size: 15px; font-weight: 600; margin: 4px 0 2px; }
    .news-body { font-size: 14px; color: var(--muted); display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
    /* Whole poster visible (no cropping), so text on it is never cut off */
    .announce-img { display: block; width: 100%; max-height: 360px; object-fit: contain; background: var(--surface-2); border-radius: 8px; margin-bottom: 14px; }
    @media (max-width: 1099.98px) {
      .home-grid { grid-template-columns: minmax(0, 1fr); grid-template-areas: "up" "cal" "recent" "news"; }
    }
    /* Phones: the month list repeated the events already in Coming up, so it is hidden
       (Coming up links to the full Calendar page). Announcements drop the icon so titles get the width. */
    @media (max-width: 767.98px) {
      .a-cal { display: none; }
      .home-grid { grid-template-areas: "up" "recent" "news"; gap: 16px; }
      .news { padding: 14px 16px; }
      .news .glyph { display: none; }
    }
    @media (max-width: 575.98px) {
      .hero-top { padding: 22px 18px 18px; }
      .hero h1 { font-size: 1.5rem; }
      .seal { width: 52px; height: 52px; }
      .greet { gap: 14px; align-items: flex-start; }
      .a-cal { padding: 14px; }
      .hero .actions, .hero .actions .btn { width: 100%; }
      .stats { grid-template-columns: repeat(2, minmax(0, 1fr)); }
      .stat { padding: 14px 18px; }
      .stat:nth-child(3) { border-left: 0; }
      .stat:nth-child(n+3) { border-top: 1px solid rgba(255,255,255,.12); }
    }
  </style>
  @if ($showTour)
    <link href="{{ asset('css/tour.css') }}?v={{ @filemtime(public_path('css/tour.css')) }}" rel="stylesheet">
  @endif
</head>
<body>
  @include('partials.resident-sidebar')

  <main class="main">
    <div class="page">

      <section class="hero">
        <div class="hero-top">
          <div class="greet">
            <span class="seal"><img src="{{ asset('images/logo.jpg') }}" alt="{{ __('Barangay Alejal seal') }}" onerror="this.parentNode.remove()"></span>
            <div class="min-w-0">
              <div class="eyebrow">{{ now()->format('l, F j') }} · {{ __('Barangay Alejal, Carmen') }}</div>
              <h1>{{ $greeting }}, {{ session('resident.first_name', __('Resident')) }}</h1>
              <p>
                @if ($open > 0)
                  {{ trans_choice('You have :count open report.|You have :count open reports.', $open, ['count' => $open]) }} {{ __('Updates from officials show up in') }} <a href="{{ url('/my-reports') }}">{{ __('My reports') }}</a>.
                @else
                  {{ __('Nothing open right now. If something in your purok needs fixing,') }} <a href="{{ url('/submit-concern') }}">{{ __('tell the barangay') }}</a>.
                @endif
              </p>
            </div>
          </div>
          <div class="actions">
            <a href="{{ url('/request-document') }}" class="btn btn-ghost"><i class="ti ti-file-text me-1"></i>{{ __('Request a document') }}</a>
            <a href="{{ url('/submit-concern') }}" class="btn btn-white"><i class="ti ti-plus me-1"></i>{{ __('Submit a concern') }}</a>
          </div>
        </div>
        <div class="stats" aria-label="{{ __('My concerns') }}">
          <a href="{{ url('/my-reports') }}" class="stat"><div class="n">{{ $stats['total'] ?? 0 }}</div><div class="l">{{ __('All concerns') }}</div></a>
          <a href="{{ url('/my-reports') }}" class="stat"><div class="n">{{ $stats['pending'] ?? 0 }}</div><div class="l"><span class="dot" style="background:#F2B35E"></span>{{ __('Pending') }}</div></a>
          <a href="{{ url('/my-reports') }}" class="stat"><div class="n">{{ $stats['progress'] ?? 0 }}</div><div class="l"><span class="dot" style="background:#00C0D1"></span>{{ __('In progress') }}</div></a>
          <a href="{{ url('/my-reports') }}" class="stat"><div class="n">{{ $stats['resolved'] ?? 0 }}</div><div class="l"><span class="dot" style="background:#6FD39A"></span>{{ __('Resolved') }}</div></a>
        </div>
        {{-- Share of concerns in each status, same colors as the dots above. Closed (rejected) ones are grey. --}}
        @php
          $seg = ['pending' => [$stats['pending'] ?? 0, '#F2B35E'], 'progress' => [$stats['progress'] ?? 0, '#00C0D1'], 'resolved' => [$stats['resolved'] ?? 0, '#6FD39A']];
          $closed = max(0, ($stats['total'] ?? 0) - array_sum(array_column($seg, 0)));
        @endphp
        <div class="statusbar" role="img" aria-label="{{ __(':pending pending, :progress in progress, :resolved resolved', ['pending' => $seg['pending'][0], 'progress' => $seg['progress'][0], 'resolved' => $seg['resolved'][0]]) }}">
          @foreach ($seg as [$count, $color])
            @if ($count)<span style="flex-grow: {{ $count }}; background: {{ $color }};"></span>@endif
          @endforeach
          @if ($closed)<span style="flex-grow: {{ $closed }}; background: rgba(255,255,255,.35);"></span>@endif
        </div>
      </section>

      <div class="home-grid">
          <section class="panel a-cal">
            <div id="homeCalendar"></div>
            <div class="legend">
              @foreach (config('pabarang.event_categories') as $c)
                <span><i class="dot" style="background:{{ $c['color'] }}"></i>{{ __($c['label']) }}</span>
              @endforeach
            </div>
          </section>

          <section class="panel a-recent">
            <div class="panel-head"><h2>{{ __('Recent activity') }}</h2><a href="{{ url('/my-reports') }}">{{ __('See all') }}</a></div>
            @forelse ($recent as $item)
              {{-- Same order as Announcements: status and date on top, then the title --}}
              <a href="{{ url('/my-reports') }}" class="row-item">
                <div class="grow">
                  <div class="d-flex align-items-center gap-2">
                    <span class="tag tag-{{ $tagFor[$item['status']] ?? 'progress' }}">{{ __($item['label']) }}</span>
                    <span class="row-meta mt-0">{{ $item['meta'] }}</span>
                  </div>
                  <div class="row-title">{{ $item['title'] }}</div>
                </div>
              </a>
            @empty
              <div class="empty">
                <strong>{{ __('Nothing filed yet') }}</strong>
                {{ __('Concerns and document requests you send will show here with their status.') }}
              </div>
            @endforelse
          </section>

          <section class="panel a-news">
            <div class="panel-head"><h2>{{ __('Announcements') }}</h2><a href="{{ url('/announcements') }}">{{ __('See all') }}</a></div>
            @forelse ($news as $n)
              @php [$nColor, $nIcon] = \App\Support\Look::announcement($n->category); @endphp
              <a href="{{ url('/announcements') }}" class="news">
                <span class="glyph c-{{ $nColor }}"><i class="ti {{ $nIcon }}"></i></span>
                <div class="min-w-0">
                  <div class="d-flex align-items-center gap-2">
                    <span class="tag tag-{{ $n->category }}">{{ __(ucwords(strtolower($n->label()))) }}</span>
                    <span class="row-meta">{{ $n->created_at->format('M j') }}</span>
                  </div>
                  <div class="news-title">{{ $n->title }}</div>
                  <div class="news-body">{{ $n->body }}</div>
                </div>
              </a>
            @empty
              <div class="empty">{{ __('No announcements yet.') }}</div>
            @endforelse
          </section>

        <aside class="panel a-up">
          <div class="panel-head"><h2>{{ __('Coming up') }}</h2><a href="{{ url('/calendar') }}">{{ __('Calendar') }}</a></div>
          @forelse ($upcoming as $i => $e)
            <div class="ev" role="button" tabindex="0" data-index="{{ $i }}">
              <div class="ev-date" aria-hidden="true">
                <div class="m" style="background: {{ $e->color() }};">{{ $e->starts_at->format('M') }}</div>
                <div class="d">{{ $e->starts_at->format('j') }}</div>
              </div>
              <div class="min-w-0">
                <div class="ev-title">{{ $e->title }}</div>
                <div class="ev-meta">{{ $e->all_day ? __('Whole day') : $e->starts_at->format('g:i A') }}@if ($e->location) · {{ $e->location }}@endif</div>
                @if ($e->canPreregister())<div class="ev-flag"><i class="ti ti-circle-check"></i> {{ __('Pre-registration open') }}</div>@endif
              </div>
            </div>
          @empty
            <div class="empty">{{ __('No events scheduled.') }}</div>
          @endforelse
        </aside>
      </div>

    </div>
  </main>

  <div class="modal fade" id="eventModal" tabindex="-1" aria-labelledby="evTitle">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <div>
            <h5 class="modal-title" id="evTitle"></h5>
            <div class="legend mt-1"><span><i class="dot" id="evDot"></i><span id="evBadge"></span></span></div>
          </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="{{ __('Close') }}"></button>
        </div>
        <div class="modal-body">
          <dl class="summary" id="evDetails"></dl>
          <div class="notice notice-ok mt-3 d-none" id="evPrereg">
            <i class="ti ti-info-circle"></i>
            <span>{{ __('This event takes pre-registration. The health center confirms your slot, and you can follow it in My reports.') }}</span>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-quiet" data-bs-dismiss="modal">{{ __('Close') }}</button>
          <a class="btn btn-primary d-none" id="evPreregBtn" href="#">{{ __('Pre-register') }}</a>
        </div>
      </div>
    </div>
  </div>

  {{-- Resident popup from Announcements > Resident Popup. Shown once per login. --}}
  @if ($showPopup)
  <div class="modal fade" id="latestAnnouncementModal" tabindex="-1" aria-labelledby="popTitle">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <div>
            <span class="tag tag-{{ $showPopup->category }} mb-2">{{ __(ucwords(strtolower(config('pabarang.announcement_categories.' . $showPopup->category)))) }}</span>
            <h5 class="modal-title" id="popTitle">{{ $showPopup->title }}</h5>
          </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="{{ __('Close') }}"></button>
        </div>
        <div class="modal-body">
          @if ($showPopup->imageUrl())
            <img src="{{ $showPopup->imageUrl() }}" class="announce-img" alt="">
          @endif
          <p class="mb-0" style="white-space:pre-line; color:var(--ink-2);">{{ $showPopup->body }}</p>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-quiet" data-bs-dismiss="modal">{{ __('Dismiss') }}</button>
          <a href="{{ url('/announcements') }}" class="btn btn-primary">{{ __('All announcements') }}</a>
        </div>
      </div>
    </div>
  </div>
  @endif

  <script src="{{ asset('vendor/bootstrap/bootstrap.bundle.min.js') }}"></script>
  <script>
    const UPCOMING = @json($upcomingJson);
    const $ = id => document.getElementById(id);
    const eventModal = new bootstrap.Modal($('eventModal'));

    function showEvent(title, color, p) {
      $('evTitle').textContent = title;
      $('evBadge').textContent = p.categoryLabel || '';
      $('evDot').style.background = color;
      const dl = $('evDetails');
      dl.replaceChildren();
      [[@js(__('When')), p.when], [@js(__('Place')), p.location], [@js(__('Details')), p.description]].filter(r => r[1]).forEach(([k, v]) => {
        const row = document.createElement('div');
        const dt = document.createElement('dt'); dt.textContent = k;
        const dd = document.createElement('dd'); dd.textContent = v;
        row.append(dt, dd); dl.append(row);
      });
      const canPrereg = !!p.preregUrl;
      $('evPrereg').classList.toggle('d-none', !canPrereg);
      $('evPreregBtn').classList.toggle('d-none', !canPrereg);
      if (canPrereg) $('evPreregBtn').href = p.preregUrl;
      eventModal.show();
    }

    const calendar = new FullCalendar.Calendar($('homeCalendar'), {
      initialView: window.innerWidth < 768 ? 'listMonth' : 'dayGridMonth',
      headerToolbar: { left: 'title', right: 'today prev,next' },
      buttonText: { today: @js(__('Today')) },
      buttonHints: { prev: @js(__('Previous month')), next: @js(__('Next month')) },
      height: 'auto',
      fixedWeekCount: false,
      dayMaxEvents: 2,
      eventDisplay: 'block',
      displayEventTime: false,
      noEventsContent: @js(__('No events this month.')),
      events: { url: @json(route('resident.calendar.feed')) },
      eventClick(info) {
        info.jsEvent.preventDefault();
        showEvent(info.event.title, info.event.backgroundColor, info.event.extendedProps);
      },
    });
    calendar.render();

    document.querySelectorAll('.ev').forEach(el => {
      const open = () => { const e = UPCOMING[el.dataset.index]; showEvent(e.title, e.backgroundColor, e.extendedProps); };
      el.addEventListener('click', open);
      el.addEventListener('keydown', ev => { if (ev.key === 'Enter' || ev.key === ' ') { ev.preventDefault(); open(); } });
    });

    @if ($showPopup)
      document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal($('latestAnnouncementModal')).show());
    @endif
  </script>

  @if ($showTour)
  {{-- Welcome tour: first visit to Home (or ?tour=1 from Settings). Engine: public/js/tour.js --}}
  <script src="{{ asset('js/tour.js') }}?v={{ @filemtime(public_path('js/tour.js')) }}"></script>
  <script>
    (function () {
      const firstName = @json(session('resident.first_name') ?: '');
      const phone = () => window.innerWidth < 992;
      const press = /Android|iPhone|iPad|iPod/i.test(navigator.userAgent) || navigator.maxTouchPoints > 1 ? @js(__('Tap')) : @js(__('Click'));

      // On phones and tablets the menu is a drawer: open it for the menu steps, close it after
      function drawer(open) {
        const sidebar = document.getElementById('residentSidebar');
        if (!phone() || !sidebar || sidebar.classList.contains('open') === open) return;
        document.getElementById('sidebarOpen').click();
      }
      // Menu groups the tour opened are closed again at the end, so the resident's own open/closed choice is kept
      const openedByTour = [];
      function expand(group) {
        const panel = document.getElementById('group-' + group);
        if (panel && !panel.classList.contains('show')) {
          bootstrap.Collapse.getOrCreateInstance(panel, { toggle: false }).show();
          if (!openedByTour.includes(panel)) openedByTour.push(panel);
        }
      }
      function collapseOpened() {
        openedByTour.forEach(panel => bootstrap.Collapse.getOrCreateInstance(panel, { toggle: false }).hide());
        openedByTour.length = 0;
      }

      // A replay from Settings (?tour=1) should not start again on refresh
      const url = new URL(window.location.href);
      if (url.searchParams.has('tour')) {
        url.searchParams.delete('tour');
        history.replaceState(history.state, '', url.pathname + url.search + url.hash);
      }

      let saved = false;
      function markDone() {
        if (saved) return;
        saved = true;
        fetch(@json(route('resident.tour.complete')), {
          method: 'POST',
          headers: { 'X-CSRF-TOKEN': @json(csrf_token()), 'Accept': 'application/json' },
          credentials: 'same-origin',
          keepalive: true,
        }).catch(() => {});
      }

      function run() {
        PbTour.start({
          labels: { start: @js(__('Start the tour')), next: @js(__('Next')), back: @js(__('Back')), skip: @js(__('Skip')), done: @js(__('Explore on my own')), step: @js(__('Step {n} of {t}')) },
          steps: [
            { icon: 'ti-confetti', title: firstName ? @js(__('Welcome to Tugon, {name}!')).replace('{name}', firstName) : @js(__('Welcome to Tugon!')),
              text: @js(__('Your account is approved. The hand will show you where to press, one step at a time. It takes about a minute, and you can skip it any time.')) },
            { target: '.hero .actions .btn-white', title: @js(__('Report a problem')),
              before: () => drawer(false),
              text: @js(__('{press} here when something in the barangay needs fixing, like a broken streetlight or uncollected garbage.')).replace('{press}', press) },
            { target: '.hero .actions .btn-ghost', title: @js(__('Request a document')),
              before: () => drawer(false),
              text: @js(__('{press} here to ask for a barangay clearance or certificate. You pick it up at the barangay hall when it is ready.')).replace('{press}', press) },
            { target: '.hero .stats', title: @js(__('Follow your reports')),
              before: () => drawer(false),
              text: @js(__('{press} any of these numbers to open My reports and read every update from the barangay.')).replace('{press}', press) },
            // Phones and tablets only (the menu button is hidden on wide screens, so this step is skipped there)
            { target: '#sidebarOpen', title: @js(__('Open the menu')),
              before: () => drawer(false),
              text: @js(__('Tap here to open the menu. Every page of Tugon is in it.')) },
            { target: ['[data-bs-target="#group-report"]', '#group-report'], placement: 'right',
              before: () => { drawer(true); expand('report'); },
              title: @js(__('Report and emergencies')),
              text: @js(__('{press} Report to submit a concern, see My reports, or find the emergency hotlines, from any page.')).replace('{press}', press) },
            { target: ['[data-bs-target="#group-services"]', '#group-services'], placement: 'right',
              before: () => { drawer(true); expand('services'); },
              title: @js(__('Barangay documents')),
              text: @js(__('{press} Services to request a clearance or certificate and see when it is ready to pick up.')).replace('{press}', press) },
            { target: '.a-up', title: @js(__('Barangay events')),
              before: () => drawer(false),
              text: @js(__('{press} an event to see when and where it is. The newest notices are under Announcements, further down.')).replace('{press}', press) },
            { target: '#accountBtn', placement: 'right',
              before: () => drawer(true),
              title: @js(__('Your account')),
              text: @js(__('{press} here for your Profile and Settings. In Settings you can turn on dark mode or larger text, and replay this tour.')).replace('{press}', press) },
            { icon: 'ti-circle-check', title: @js(__('You are all set!')),
              before: () => { drawer(false); markDone(); },
              text: @js(__('Start with your first concern, or look around on your own. Help & FAQ in the menu answers common questions.')),
              actions: [{ label: @js(__('Submit a concern')), href: @json(url('/submit-concern')), primary: true }] },
          ],
          onEnd: () => { drawer(false); collapseOpened(); markDone(); },
        });
      }

      // Start once the page has settled (calendar drawn, fonts loaded)
      if (document.readyState === 'complete') setTimeout(run, 400);
      else window.addEventListener('load', () => setTimeout(run, 400));
    })();
  </script>
  @endif
</body>
</html>
