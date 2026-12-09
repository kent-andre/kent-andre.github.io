<?php

use App\Models\Admin;
use App\Models\Resident;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Bus;
use Illuminate\Support\Facades\Storage;

uses(RefreshDatabase::class);

beforeEach(function () {
    Storage::fake('local');
    Bus::fake();
});

/**
 * @return array<string, mixed>
 */
function retryRegistration(array $overrides = []): array
{
    return array_merge([
        'first_name' => 'Ana',
        'last_name' => 'Lim',
        'birthdate' => '1992-07-15',
        'gender' => 'Female',
        'civil_status' => 'Single',
        'email' => 'ana@example.com',
        'mobile_number' => '09171112222',
        'purok' => 'Purok 2',
        'address' => 'Purok 2, Barangay Alejal',
        'password' => 'Kalye#Tubig42',
        'password_confirmation' => 'Kalye#Tubig42',
        'id_type' => "Driver's License",
        'valid_id' => UploadedFile::fake()->image('id.jpg', 800, 500),
        'data_consent' => '1',
    ], $overrides);
}

function existingAccount(string $status, array $overrides = []): Resident
{
    return Resident::create(array_merge([
        'first_name' => 'Ana',
        'last_name' => 'Lim',
        'birthdate' => '1992-07-15',
        'gender' => 'Female',
        'civil_status' => 'Single',
        'email' => 'ana@example.com',
        'password' => 'Resident123',
        'purok' => 'Purok 2',
        'address' => 'Purok 2, Barangay Alejal',
        'contact' => '09171112222',
        'id_type' => 'PhilSys National ID',
        'valid_id_path' => 'valid-ids/old.jpg',
        'status' => $status,
        'reject_reason' => $status === 'rejected' ? 'ID photo is blurry' : null,
    ], $overrides));
}

function signInAsAccountsOfficial(): void
{
    $admin = Admin::create([
        'name' => 'Hon. Liza Bugais Adran',
        'position' => 'Punong Barangay',
        'email' => 'captain@pabarang.test',
        'password' => 'Captain12345',
        'role' => 'captain',
        'is_active' => true,
    ]);
    session(['admin_logged_in' => true, 'admin' => $admin->sessionData()]);
}

/**
 * @return array<string, mixed>
 */
function accountRow(string $email): array
{
    return collect(test()->get('/admin/accounts')->assertOk()->viewData('residents'))->firstWhere('email', $email);
}

test('a rejected resident can register again with the same email, replacing the rejected record', function () {
    $old = existingAccount('rejected');
    Storage::disk('local')->put('valid-ids/old.jpg', 'old');

    $this->post('/register', retryRegistration(['address' => 'Purok 2, near the chapel']))
        ->assertSessionHasNoErrors()
        ->assertRedirect('/register');

    expect(Resident::where('email', 'ana@example.com')->count())->toBe(1);
    expect($old->fresh())
        ->status->toBe('pending')
        ->reject_reason->toBeNull()
        ->id_type->toBe("Driver's License")
        ->address->toBe('Purok 2, near the chapel');
    Storage::disk('local')->assertMissing('valid-ids/old.jpg');
    Storage::disk('local')->assertExists($old->fresh()->valid_id_path);
});

test('an email of a pending or approved account still cannot be registered again', function (string $status) {
    existingAccount($status);

    $this->post('/register', retryRegistration())->assertSessionHasErrors('email');

    expect(Resident::where('email', 'ana@example.com')->value('status'))->toBe($status);
})->with(['pending', 'approved']);

test('a pending registration with the same name and birthdate as another account is marked as a possible duplicate', function () {
    existingAccount('approved', ['resident_no' => 'ALJ-2026-0001', 'contact' => '09990000000']);
    existingAccount('pending', ['email' => 'ana.new@example.com', 'contact' => '09171234567', 'id_type' => "Driver's License"]);
    signInAsAccountsOfficial();

    expect(accountRow('ana.new@example.com')['duplicates'])->toHaveCount(1)
        ->and(accountRow('ana.new@example.com')['duplicates'][0])
        ->toMatchArray(['residentId' => 'ALJ-2026-0001', 'status' => 'approved', 'match' => 'Same name and birthdate']);
});

test('a pending registration with the same mobile number as another account is marked as a possible duplicate', function () {
    existingAccount('rejected', ['first_name' => 'Anna', 'email' => 'anna@example.com']);
    existingAccount('pending', ['email' => 'ana.new@example.com', 'birthdate' => '1992-07-16']);
    signInAsAccountsOfficial();

    expect(accountRow('ana.new@example.com')['duplicates'][0])
        ->toMatchArray(['status' => 'rejected', 'reason' => 'ID photo is blurry', 'match' => 'Same mobile number']);
});

test('a registration from a different person is not marked as a duplicate', function () {
    existingAccount('approved');
    existingAccount('pending', ['first_name' => 'Rosa', 'email' => 'rosa@example.com', 'contact' => '09170000000']);
    signInAsAccountsOfficial();

    expect(accountRow('rosa@example.com')['duplicates'])->toBe([]);
});
