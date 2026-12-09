<?php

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

test('a report without a location is rejected', function () {
    $this->postJson('/concerns', [
        'category' => 'Noise',
        'description' => 'Loud karaoke past midnight',
        'purok' => 'Purok 1A',
        'contact' => '09171234567',
        'evidence' => UploadedFile::fake()->image('photo.jpg'),
        'data_consent' => '1',
    ])->assertJsonValidationErrors([
        'latitude' => 'Please add the location of the concern.',
        'longitude' => 'Please add the location of the concern.',
    ]);

    expect(Concern::count())->toBe(0);
});

test('a report keeps its location', function () {
    $this->postJson('/concerns', [
        'category' => 'Noise',
        'description' => 'Loud karaoke past midnight',
        'purok' => 'Purok 1A',
        'contact' => '09171234567',
        'latitude' => '7.385000',
        'longitude' => '125.658200',
        'evidence' => UploadedFile::fake()->image('photo.jpg'),
        'data_consent' => '1',
    ])->assertCreated();

    $concern = Concern::first();
    expect((float) $concern->latitude)->toBe(7.385)
        ->and((float) $concern->longitude)->toBe(125.6582);
});
