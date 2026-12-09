@php
  /*
   | Data: Resident\PortalController@myReports
   |   $myDocs     - this resident's document requests with their status log
   |                 (document_request_logs) and the admin's "Note to resident".
   |   $myConcerns - this resident's concerns (concerns.resident_id).
   | Only the logged-in resident's own rows are ever passed to this view.
   */
  $docTypes = config('pabarang.doc_types');
  $concernDefaultMsg = [
    'pending'  => __('Your concern is in the queue. This page will update once an official has looked at it.'),
    'progress' => __('An official is working on your concern. Updates will show here.'),
    'resolved' => __('This concern is resolved. If the problem comes back, please file a new concern.'),
    'rejected' => __('The barangay closed this concern. If you still need help, please file a new one.'),
  ];
  // One word per status, the same words the admin Documents page uses
  $docSteps = [
    'doc'  => ['pending' => __('Request received'), 'processing' => __('Processing'), 'ready' => __('Ready for pickup'), 'completed' => __('Completed'), 'rejected' => __('Rejected')],
    'vacc' => ['pending' => __('Request received'), 'processing' => __('Processing'), 'ready' => __('Scheduled'), 'completed' => __('Vaccinated'), 'rejected' => __('Rejected')],
  ];
  $docPillText = ['pending' => __('Pending'), 'processing' => __('Processing'), 'ready' => __('Ready for pickup'), 'completed' => __('Completed'), 'rejected' => __('Rejected')];
  $docFilter   = ['pending' => 'pending', 'processing' => 'progress', 'ready' => 'progress', 'completed' => 'resolved', 'rejected' => 'rejected'];
  // Shown when the admin has not written a note yet.
  $docDefaultMsg = [
    'pending'    => __('Your request is in the queue. An official will check it and your valid ID soon.'),
    'processing' => __('An official is working on your request. This page will show when it is ready.'),
    'ready'      => __('Your document is ready. Pick it up at the barangay hall, weekdays 8 AM to 5 PM.'),
    'ready_vacc' => __('Your vaccination schedule is confirmed.'),
    'completed'  => __('This request is complete.'),
    'rejected'   => __('Your request was not approved. You can send a new request with the correction.'),
  ];
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
  @include('partials.resident-head', ['title' => __('My reports')])
  <style>
    .toolbar { display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; margin-bottom: 14px; }
    .toolbar .form-select { width: auto; min-width: 170px; font-size: 14px; padding-top: 7px; padding-bottom: 7px; }
    .report { cursor: pointer; }
    .report .row-meta { white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

    .steps { list-style: none; margin: 0; padding: 0; }
    .steps li { position: relative; padding: 0 0 18px 26px; }
    .steps li:last-child { padding-bottom: 0; }
    .steps li::before { content: ''; position: absolute; left: 4px; top: 6px; width: 10px; height: 10px; border-radius: 50%; background: var(--ink-2); }
    .steps li::after { content: ''; position: absolute; left: 8px; top: 18px; bottom: 2px; width: 2px; background: var(--line); }
    .steps li:last-child::after { display: none; }
    .steps li.is-rejected::before { background: var(--bad); }
    .steps li:last-child:not(.is-rejected)::before { background: var(--ok); box-shadow: 0 0 0 3px var(--ok-bg); }
    .steps .s-label { font-size: 14.5px; font-weight: 600; }
    .steps .s-date { font-size: 13px; color: var(--muted); }

    .msg { margin-top: 20px; padding: 14px 16px; border-radius: 8px; background: var(--surface-2); }
    .msg-from { font-size: 13px; font-weight: 600; color: var(--muted); display: flex; align-items: center; gap: 6px; margin-bottom: 4px; }
    .msg p { margin: 0; font-size: 15px; }
    .ref-line { font-size: 13.5px; color: var(--muted); margin-bottom: 18px; }
    @media (max-width: 575.98px) {
      .toolbar .form-select { width: 100%; }
      .report .tag { display: none; }
      .report .tag-mobile { display: inline-flex; margin-top: 6px; }
    }
    .tag-mobile { display: none; }
  </style>
</head>
<body>
  @include('partials.resident-sidebar')

  <main class="main">
    <div class="page page-mid">
      <header class="page-head">
        <div>
          <h1>{{ __('My reports') }}</h1>
          <p class="lead">{{ __("Concerns and document requests you've filed. Only you and barangay officials can see them.") }}</p>
        </div>
        <div class="actions">
          <a href="{{ url('/request-document') }}" class="btn btn-quiet"><i class="ti ti-file-text me-1"></i>{{ __('Request a document') }}</a>
          <a href="{{ url('/submit-concern') }}" class="btn btn-primary"><i class="ti ti-plus me-1"></i>{{ __('New concern') }}</a>
        </div>
      </header>

      @php
        // Only confirm a code that really is one of this resident's concerns
        $filedCode = session('filed') ?? request('filed');
        if ($filedCode && ! collect($myConcerns)->contains('ref', $filedCode)) {
            $filedCode = null;
        }
      @endphp
      @if (session('filed_doc'))
        <div class="notice notice-ok mb-4" role="status">
          <i class="ti ti-circle-check"></i>
          <span>{{ __(':name requested. Your reference is', ['name' => __(session('filed_doc.name'))]) }} <strong class="mono">{{ session('filed_doc.ref') }}</strong>.</span>
        </div>
      @elseif ($filedCode)
        <div class="notice notice-ok mb-4" role="status">
          <i class="ti ti-circle-check"></i>
          <span>{{ __('Concern sent. Your tracking code is') }} <strong class="mono">{{ $filedCode }}</strong>.</span>
        </div>
      @endif

      <div class="toolbar">
        <div class="seg" role="group" aria-label="{{ __('Filter by type') }}">
          <button type="button" class="active" data-type-filter="all" aria-pressed="true">{{ __('All') }}</button>
          <button type="button" data-type-filter="concern" aria-pressed="false">{{ __('Concerns') }}</button>
          <button type="button" data-type-filter="document" aria-pressed="false">{{ __('Documents') }}</button>
        </div>
        <select class="form-select" id="statusFilter" aria-label="{{ __('Filter by status') }}">
          <option value="all">{{ __('Any status') }}</option>
          <option value="pending">{{ __('Pending') }}</option>
          <option value="progress">{{ __('In progress') }}</option>
          <option value="resolved">{{ __('Resolved') }}</option>
          <option value="rejected">{{ __('Rejected') }}</option>
        </select>
      </div>

      <div class="panel">
        @foreach ($myConcerns as $c)
          @php $tag = $c['filter'] ?? 'progress'; @endphp
          <button type="button" class="row-item report" data-type="concern" data-status="{{ $c['filter'] }}" data-bs-toggle="modal" data-bs-target="#concernModal{{ $c['id'] }}">
            @php [$cColor, $cIcon] = \App\Support\Look::concern($c['category']); @endphp
            <span class="glyph c-{{ $cColor }}"><i class="ti {{ $cIcon }}"></i></span>
            <span class="grow">
              <span class="row-title d-block text-truncate">{{ $c['title'] }}</span>
              <span class="row-meta d-block">{{ collect([__($c['category']), $c['zone'], __('Filed :date', ['date' => $c['filed']->format('M j')])])->filter()->implode(' · ') }}</span>
              <span class="tag tag-mobile tag-{{ $tag }}">{{ __($c['label']) }}</span>
            </span>
            <span class="tag tag-{{ $tag }}">{{ __($c['label']) }}</span>
            <i class="ti ti-chevron-right row-chev"></i>
          </button>
        @endforeach

        @foreach ($myDocs as $i => $d)
          @php
            $isVacc  = $d['type'] === 'vaccination';
            $pill    = $isVacc && in_array($d['status'], ['ready', 'completed']) ? $docSteps['vacc'][$d['status']] : $docPillText[$d['status']];
            $filedOn = \Carbon\Carbon::parse($d['log'][0][1])->format('M j');
          @endphp
          <button type="button" class="row-item report" data-type="document" data-status="{{ $docFilter[$d['status']] }}" data-bs-toggle="modal" data-bs-target="#docModal{{ $i }}">
            <span class="glyph c-{{ \App\Support\Look::document($d['type']) }}"><i class="ti {{ $docTypes[$d['type']]['icon'] }}"></i></span>
            <span class="grow">
              <span class="row-title d-block text-truncate">{{ __($docTypes[$d['type']]['name']) }}</span>
              <span class="row-meta d-block">{{ $d['summary'] }} · {{ __('Requested :date', ['date' => $filedOn]) }}</span>
              <span class="tag tag-mobile tag-{{ $d['status'] }}">{{ $pill }}</span>
            </span>
            <span class="tag tag-{{ $d['status'] }}">{{ $pill }}</span>
            <i class="ti ti-chevron-right row-chev"></i>
          </button>
        @endforeach

        <div id="emptyState" class="empty d-none">
          <strong>{{ __('Nothing to show') }}</strong>
          <span id="emptyText">{{ __('Concerns and document requests you file will appear here with their status.') }}</span>
        </div>
      </div>
    </div>
  </main>

  @foreach ($myConcerns as $c)
    @php
      $changed = \Carbon\Carbon::parse($c['changed'] ?? $c['filed']);
      $message = $c['note'] ?: ($concernDefaultMsg[$c['bucket']] ?? $concernDefaultMsg['progress']);
    @endphp
    <div class="modal fade" id="concernModal{{ $c['id'] }}" tabindex="-1" aria-labelledby="concernTitle{{ $c['id'] }}">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="concernTitle{{ $c['id'] }}">{{ $c['title'] }}</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="{{ __('Close') }}"></button>
          </div>
          <div class="modal-body">
            <div class="ref-line"><span class="mono">{{ $c['ref'] }}</span> · {{ collect([__($c['category']), $c['zone']])->filter()->implode(' · ') }}</div>
            <ol class="steps">
              <li><div class="s-label">{{ __('Submitted') }}</div><div class="s-date">{{ $c['filed']->format('M j, Y') }}</div></li>
              @if ($c['status'] !== 'pending')
                <li class="{{ $c['status'] === 'rejected' ? 'is-rejected' : '' }}"><div class="s-label">{{ __($c['label']) }}</div><div class="s-date">{{ $changed->format('M j, Y') }}</div></li>
              @endif
            </ol>
            <div class="msg">
              <div class="msg-from"><i class="ti ti-building-community"></i>{{ $c['note'] ? __('Barangay Alejal') . ' · ' . $changed->format('M j') : __('Status') }}</div>
              <p>{{ $message }}</p>
            </div>
          </div>
          <div class="modal-footer justify-content-start">
            @if ($c['bucket'] === 'resolved')
              <span class="hint">{{ __('Happened again?') }} <a href="{{ url('/submit-concern') }}">{{ __('File a new concern') }}</a>.</span>
            @else
              <span class="hint">{{ __('To add details, visit the barangay hall or call the office and mention') }} <strong class="mono">{{ $c['ref'] }}</strong>.</span>
            @endif
          </div>
        </div>
      </div>
    </div>
  @endforeach

  @foreach ($myDocs as $i => $d)
    @php
      $isVacc   = $d['type'] === 'vaccination';
      $docName  = __($docTypes[$d['type']]['name']);
      $steps    = $docSteps[$isVacc ? 'vacc' : 'doc'];
      $lastDate = \Carbon\Carbon::parse(end($d['log'])[1])->format('M j');
      $message  = $d['note'] ?: ($docDefaultMsg[($isVacc && $d['status'] === 'ready') ? 'ready_vacc' : $d['status']]);
    @endphp
    <div class="modal fade" id="docModal{{ $i }}" tabindex="-1" aria-labelledby="docTitle{{ $i }}">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="docTitle{{ $i }}">{{ $docName }}</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="{{ __('Close') }}"></button>
          </div>
          <div class="modal-body">
            <div class="ref-line"><span class="mono">{{ $d['ref'] }}</span> · {{ $d['summary'] }}</div>
            <ol class="steps">
              @foreach ($d['log'] as $entry)
                <li class="{{ $entry[0] === 'rejected' ? 'is-rejected' : '' }}">
                  <div class="s-label">{{ $steps[$entry[0]] }}</div>
                  <div class="s-date">{{ \Carbon\Carbon::parse($entry[1])->format('M j, Y') }}</div>
                </li>
              @endforeach
            </ol>
            <div class="msg">
              <div class="msg-from"><i class="ti ti-building-community"></i>{{ $d['note'] ? __('Barangay Alejal') . ' · ' . $lastDate : __('Status') }}</div>
              <p>{{ $message }}</p>
            </div>
          </div>
          <div class="modal-footer {{ $d['status'] === 'rejected' ? '' : 'justify-content-start' }}">
            @if (in_array($d['status'], ['pending', 'processing', 'ready']))
              <span class="hint">{{ __('Questions? Visit the barangay hall or call the office and mention') }} <strong class="mono">{{ $d['ref'] }}</strong>.</span>
            @elseif ($d['status'] === 'rejected')
              <a href="{{ url('/request-document') }}" class="btn btn-primary">{{ __('Request again') }}</a>
            @else
              <span class="hint">{{ __('This request is complete.') }}</span>
            @endif
          </div>
        </div>
      </div>
    </div>
  @endforeach

  <script src="{{ asset('vendor/bootstrap/bootstrap.bundle.min.js') }}"></script>
  <script>
    // Type (All / Concerns / Documents) and status filters work together.
    // Runs once on load too, so a brand-new account sees the empty state.
    (function () {
      var typeBtns = document.querySelectorAll('[data-type-filter]');
      var statusSel = document.getElementById('statusFilter');
      var empty = document.getElementById('emptyState');
      var total = document.querySelectorAll('.report').length;
      var type = 'all';

      function apply() {
        var status = statusSel.value, shown = 0;
        document.querySelectorAll('.report').forEach(function (row) {
          var match = (status === 'all' || row.dataset.status === status) && (type === 'all' || row.dataset.type === type);
          row.classList.toggle('d-none', !match);
          if (match) shown++;
        });
        empty.classList.toggle('d-none', shown > 0);
        document.getElementById('emptyText').textContent = total
          ? @js(__('Nothing matches these filters.'))
          : @js(__('Concerns and document requests you file will appear here with their status.'));
      }
      typeBtns.forEach(function (btn) {
        btn.addEventListener('click', function () {
          typeBtns.forEach(function (b) { b.classList.remove('active'); b.setAttribute('aria-pressed', 'false'); });
          this.classList.add('active'); this.setAttribute('aria-pressed', 'true');
          type = this.dataset.typeFilter;
          apply();
        });
      });
      statusSel.addEventListener('change', apply);
      apply();
    })();
  </script>
</body>
</html>
