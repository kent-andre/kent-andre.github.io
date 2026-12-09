<?php

use App\Jobs\CheckConcernPhoto;
use App\Models\Concern;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Bus;
use Illuminate\Support\Facades\Storage;

uses(RefreshDatabase::class);

beforeEach(function () {
    Storage::fake('local');
    Bus::fake();
});

function concernReport(string $category, array $overrides = []): array
{
    return array_merge([
        'category' => $category,
        'description' => 'Loud karaoke past midnight',
        'purok' => 'Purok 1A',
        'contact' => '09171234567',
        'latitude' => '7.385000',
        'longitude' => '125.658200',
        'data_consent' => '1',
    ], $overrides);
}

test('every category needs a photo', function (string $category) {
    $this->postJson('/concerns', concernReport($category))->assertJsonValidationErrors('evidence');

    expect(Concern::count())->toBe(0);
})->with(['Crime/Safety', 'Environment', 'Infrastructure', 'Water Supply', 'Streetlights', 'Noise', 'Other']);

test('a photo is saved and checked when given', function () {
    $this->postJson('/concerns', concernReport('Noise', [
        'evidence' => UploadedFile::fake()->image('photo.jpg'),
    ]))->assertCreated();

    expect(Concern::first()->evidence_path)->not->toBeNull();
    Bus::assertDispatched(CheckConcernPhoto::class);
});

test('a new report gets a TG tracking code', function () {
    $this->postJson('/concerns', concernReport('Noise', [
        'evidence' => UploadedFile::fake()->image('photo.jpg'),
    ]))->assertCreated();

    expect(Concern::first()->tracking_code)->toMatch('/^TG-\d{4}-[A-HJ-NP-Z2-9]{6}$/');
});
