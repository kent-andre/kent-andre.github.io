<?php

use App\Models\Admin;
use App\Models\Resident;
use Illuminate\Foundation\Testing\RefreshDatabase;

uses(RefreshDatabase::class);

function passwordResident(): Resident
{
    $resident = Resident::create([
        'first_name' => 'Lito', 'last_name' => 'Garcia', 'birthdate' => '1985-01-20',
        'gender' => 'Male', 'civil_status' => 'Married', 'email' => 'lito@example.com',
        'password' => 'Resident123', 'purok' => 'Purok 2', 'address' => 'Purok 2, Barangay Alejal',
        'contact' => '09171234511', 'id_type' => 'PhilSys National ID', 'status' => 'approved',
    ]);
    session(['resident_logged_in' => true, 'resident' => $resident->sessionData()]);

    return $resident;
}

function passwordOfficial(string $role = 'staff'): Admin
{
    $admin = Admin::create([
        'name' => 'Rosa Lim', 'position' => 'Barangay Staff', 'email' => 'rosa@pabarang.test',
        'password' => 'Official12345', 'role' => $role, 'is_active' => true,
    ]);
    session(['admin_logged_in' => true, 'admin' => $admin->sessionData()]);

    return $admin;
}

test('a resident password change on another device logs this device out', function () {
    $resident = passwordResident();

    $resident->update(['password' => 'Changed!Pass987']);

    $this->get('/home')->assertRedirect('/login');
    expect(session('resident_logged_in'))->toBeNull();
});

test('the resident who changed the password stays logged in', function () {
    passwordResident();

    $this->post('/settings/password', [
        'current_password' => 'Resident123',
        'password' => 'Changed!Pass987',
        'password_confirmation' => 'Changed!Pass987',
    ])->assertSessionHasNoErrors();

    $this->get('/home')->assertOk();
});

test('an official is logged out when their password is reset elsewhere', function () {
    $admin = passwordOfficial();

    $admin->update(['password' => 'Changed!Pass987']);

    $this->get('/admin/dashboard')->assertRedirect('/admin-login');
});

test('the official who changed their own password stays logged in', function () {
    passwordOfficial();

    $this->post('/admin/password', [
        'current_password' => 'Official12345',
        'password' => 'Changed!Pass987',
        'password_confirmation' => 'Changed!Pass987',
    ])->assertSessionHasNoErrors();

    $this->get('/admin/dashboard')->assertOk();
});
