{{-- "call the barangay emergency team at …, or 911", or just "call 911" when no BARANGAY_HOTLINE is set --}}
@if (\App\Support\EmergencyTeam::hotline())
{{ __('call the barangay emergency team at') }} <a href="tel:{{ \App\Support\EmergencyTeam::dialNumber() }}" class="alert-link">{{ \App\Support\EmergencyTeam::displayNumber() }}</a>{{ __(', or') }} <strong>911</strong>
@else
{{ __('call') }} <a href="tel:911" class="alert-link">911</a>
@endif
