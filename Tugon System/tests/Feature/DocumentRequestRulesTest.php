<?php

use App\Models\DocumentRequest;
use App\Models\Resident;
use Illuminate\Database\QueryException;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Queue;
use Illuminate\Support\Facades\Storage;

uses(RefreshDatabase::class);

beforeEach(function () {
    Storage::fake('local');
    Queue::fake();

    $this->resident = Resident::create([
        'first_name' => 'Lorna', 'last_name' => 'Bautista', 'birthdate' => '1950-06-01',
        'gender' => 'Female', 'civil_status' => 'Widowed', 'email' => 'lorna@example.com',
        'password' => 'Resident123', 'purok' => 'Purok 1', 'address' => 'Purok 1, Barangay Alejal',
        'contact' => '09171234522', 'id_type' => 'PhilSys National ID', 'status' => 'approved',
    ]);
    session(['resident_logged_in' => true, 'resident' => $this->resident->sessionData()]);
});

function seniorIdForm(string $birthdate): array
{
    return [
        'id_type' => 'senior',
        'full_name' => 'Lorna Bautista',
        'birthdate' => $birthdate,
        'valid_id' => UploadedFile::fake()->image('id.jpg'),
    ];
}

test('a Senior Citizen ID needs the holder to be at least 60', function () {
    $this->post('/request-document/id', seniorIdForm(now()->subYears(59)->toDateString()))
        ->assertSessionHasErrorsIn('id', ['birthdate' => 'A Senior Citizen ID is only for residents aged 60 and above.']);

    expect(DocumentRequest::count())->toBe(0);
});

test('a Senior Citizen ID is accepted from age 60', function () {
    $this->post('/request-document/id', seniorIdForm(now()->subYears(60)->toDateString()))
        ->assertRedirect('/my-reports');

    expect(DocumentRequest::where('type', 'id')->count())->toBe(1);
});

test('uploaded files are removed when the request cannot be saved', function () {
    DB::statement('DROP TABLE document_request_logs');

    $this->withoutExceptionHandling();
    expect(fn () => $this->post('/request-document/id', seniorIdForm('1950-06-01')))->toThrow(QueryException::class);

    expect(Storage::disk('local')->allFiles())->toBe([]);
});

test('request numbers keep counting past 9999 in a year', function () {
    $year = now()->year;
    foreach (['9998', '9999'] as $n) {
        DocumentRequest::create([
            'ref' => "DOC-{$year}-{$n}", 'resident_id' => $this->resident->id, 'type' => 'clearance',
            'status' => 'pending', 'summary' => 'Test', 'details' => [],
        ]);
    }

    expect(DB::transaction(fn () => DocumentRequest::nextRef()))->toBe("DOC-{$year}-10000");

    DocumentRequest::create([
        'ref' => "DOC-{$year}-10000", 'resident_id' => $this->resident->id, 'type' => 'clearance',
        'status' => 'pending', 'summary' => 'Test', 'details' => [],
    ]);

    expect(DB::transaction(fn () => DocumentRequest::nextRef()))->toBe("DOC-{$year}-10001");
});
