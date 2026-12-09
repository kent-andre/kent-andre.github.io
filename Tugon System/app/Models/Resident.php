<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Resident extends Model
{
    protected $fillable = [
        'first_name', 'middle_name', 'last_name', 'birthdate', 'gender', 'civil_status', 'occupation',
        'email', 'password', 'purok', 'address', 'contact', 'emergency_contact', 'id_type', 'valid_id_path',
        'status', 'resident_no', 'approved_at', 'reject_reason', 'tour_completed_at',
        'id_check', 'id_sha256', 'id_dhash',
    ];

    protected $hidden = ['password', 'remember_token'];

    protected $casts = [
        'password' => 'hashed',
        'birthdate' => 'date',
        'approved_at' => 'datetime',
        'tour_completed_at' => 'datetime',
        'id_check' => 'array',
    ];

    /** True until the resident finishes or skips the welcome tour shown on their first visit to Home. */
    public function needsTour(): bool
    {
        return $this->tour_completed_at === null;
    }

    /**
     * What is kept in session('resident'), read by the portal pages and the concern form.
     *
     * password_check changes with the password, so EnsureResident can end the
     * sessions on other devices after a password change or reset.
     *
     * @return array{id: int, email: string, first_name: string, full_name: string, purok: ?string, password_check: string}
     */
    public function sessionData(): array
    {
        return [
            'id' => $this->id,
            'email' => $this->email,
            'first_name' => $this->first_name,
            'full_name' => trim("{$this->first_name} {$this->last_name}"),
            'purok' => $this->purok,
            'password_check' => $this->passwordCheck(),
        ];
    }

    /** A keyed hash of the stored password hash: never the password itself. */
    public function passwordCheck(): string
    {
        return hash_hmac('sha256', (string) $this->password, (string) config('app.key'));
    }

    public function fullName(): string
    {
        return trim(preg_replace('/\s+/', ' ', "{$this->first_name} {$this->middle_name} {$this->last_name}"));
    }
}
