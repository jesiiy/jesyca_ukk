<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Denda extends Model
{
    protected $table = 'denda';

    protected $fillable = [
        'user_id',
        'book_id',
        'loan_id',
        'tipe_denda',
        'nominal_denda',
        'keterangan',
        'status_persetujuan',
        'status_pembayaran',
        'konfirmator_id',
        'tanggal_approval',
        'catatan_approval',
        'petugas_id',
        'tanggal_konfirmasi_bayar',
        'keterangan_pembayaran',
    ];

    protected $casts = [
        'tanggal_approval' => 'datetime',
        'tanggal_konfirmasi_bayar' => 'datetime',
    ];

    // Relationships
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function book()
    {
        return $this->belongsTo(Book::class);
    }

    public function loan()
    {
        return $this->belongsTo(\App\Models\PeminjamanBuku::class, 'loan_id');
    }

    public function konfirmator()
    {
        return $this->belongsTo(User::class, 'konfirmator_id');
    }

    public function petugas()
    {
        return $this->belongsTo(User::class, 'petugas_id');
    }

    // Scopes
    public function scopePending($query)
    {
        return $query->where('status_persetujuan', 'pending');
    }

    public function scopeApproved($query)
    {
        return $query->where('status_persetujuan', 'approved');
    }

    public function scopeRejected($query)
    {
        return $query->where('status_persetujuan', 'rejected');
    }

    public function scopeBelumBayar($query)
    {
        return $query->where('status_pembayaran', 'belum_bayar');
    }

    public function scopeSudahBayar($query)
    {
        return $query->where('status_pembayaran', 'sudah_bayar');
    }

    // Accessors
    public function getTipeLabel()
    {
        return match($this->tipe_denda) {
            'kerusakan' => 'Kerusakan',
            'hilang' => 'Hilang',
            default => 'Unknown'
        };
    }

    public function getStatusApprovalLabel()
    {
        return match($this->status_persetujuan) {
            'pending' => 'Menunggu Persetujuan',
            'approved' => 'Disetujui',
            'rejected' => 'Ditolak',
            default => 'Unknown'
        };
    }

    public function getStatusPembayaranLabel()
    {
        return match($this->status_pembayaran) {
            'belum_bayar' => 'Belum Bayar',
            'sudah_bayar' => 'Sudah Bayar',
            default => 'Unknown'
        };
    }

    public function getStatusApprovalColor()
    {
        return match($this->status_persetujuan) {
            'pending' => 'warning',
            'approved' => 'success',
            'rejected' => 'danger',
            default => 'secondary'
        };
    }

    public function getStatusPembayaranColor()
    {
        return match($this->status_pembayaran) {
            'belum_bayar' => 'danger',
            'sudah_bayar' => 'success',
            default => 'secondary'
        };
    }
}
