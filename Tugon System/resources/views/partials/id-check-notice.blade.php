{{-- ID upload notice (registration and Request a document). Same idea as partials/photo-check-consent. --}}
@if (in_array(config('photo_check.driver'), ['ai', 'sightengine'], true))
    {{ __('Your ID photo is checked automatically, including by an AI service (:service), for signs it is AI-generated or edited. Anything flagged is only marked for an official to look at.', ['service' => config('photo_check.driver') === 'sightengine' ? 'Sightengine' : "Anthropic's Claude"]) }}
@else
    {{ __('Your ID photo is checked automatically for signs it is AI-generated or edited. Anything flagged is only marked for an official to look at.') }}
@endif
