<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('denda', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id')->comment('Peminjam/Member');
            $table->unsignedBigInteger('book_id')->nullable()->comment('Buku yang rusak/hilang');
            $table->unsignedBigInteger('loan_id')->nullable()->comment('Referensi peminjaman');
            $table->enum('tipe_denda', ['kerusakan', 'hilang'])->default('kerusakan')->comment('Tipe denda');
            $table->decimal('nominal_denda', 10, 2)->default(0)->comment('Nominal denda dalam rupiah');
            $table->text('keterangan')->nullable()->comment('Deskripsi kerusakan/hilang');
            $table->enum('status_persetujuan', ['pending', 'approved', 'rejected'])->default('pending')->comment('Status approval denda');
            $table->enum('status_pembayaran', ['belum_bayar', 'sudah_bayar'])->default('belum_bayar')->comment('Status pembayaran');
            $table->unsignedBigInteger('konfirmator_id')->nullable()->comment('Admin yang approve denda');
            $table->timestamp('tanggal_approval')->nullable()->comment('Waktu approval denda');
            $table->text('catatan_approval')->nullable()->comment('Catatan dari admin saat approve');
            $table->unsignedBigInteger('petugas_id')->nullable()->comment('Petugas yang confirm pembayaran');
            $table->timestamp('tanggal_konfirmasi_bayar')->nullable()->comment('Waktu konfirmasi pembayaran');
            $table->text('keterangan_pembayaran')->nullable()->comment('Keterangan pembayaran (bukti transfer, dll)');
            $table->timestamps();

            // Foreign Keys
            $table->foreign('user_id')->references('id')->on('users')->onDelete('cascade');
            $table->foreign('book_id')->references('id')->on('books')->onDelete('set null');
            $table->foreign('loan_id')->references('id')->on('peminjaman_buku')->onDelete('set null');
            $table->foreign('konfirmator_id')->references('id')->on('users')->onDelete('set null');
            $table->foreign('petugas_id')->references('id')->on('users')->onDelete('set null');

            // Indexes
            $table->index('user_id');
            $table->index('book_id');
            $table->index('loan_id');
            $table->index('status_persetujuan');
            $table->index('status_pembayaran');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('denda');
    }
};
