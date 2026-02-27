<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Session;
use App\Models\Denda;
use App\Models\User;
use App\Models\Book;
use App\Models\PeminjamanBuku;
use App\Helpers\DiscordHelper;

class FineController extends Controller
{
    // ===== DAFTAR DENDA (ADMIN) =====
    public function index(Request $request)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $denda = Denda::with('user', 'book', 'konfirmator', 'petugas')
                ->orderBy('created_at', 'desc');

            // Filter
            if ($request->status_persetujuan) {
                $denda = $denda->where('status_persetujuan', $request->status_persetujuan);
            }
            if ($request->status_pembayaran) {
                $denda = $denda->where('status_pembayaran', $request->status_pembayaran);
            }
            if ($request->tipe_denda) {
                $denda = $denda->where('tipe_denda', $request->tipe_denda);
            }
            if ($request->search) {
                $search = $request->search;
                $denda = $denda->whereHas('user', function ($q) use ($search) {
                    $q->where('name', 'like', "%$search%")
                      ->orWhere('email', 'like', "%$search%");
                });
            }

            $denda = $denda->get();

            return view('denda/index', compact('denda'));
        }
        return view('404');
    }

    // ===== FORM AJUKAN DENDA =====
    public function create()
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $users = User::where('level', '!=', 5)->where('level', '!=', 6)->get();
            $books = Book::all();
            $loans = PeminjamanBuku::with('user', 'book')->get();

            return view('denda/create', compact('users', 'books', 'loans'));
        }
        return view('404');
    }

    // ===== SIMPAN DENDA BARU =====
    public function store(Request $request)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $request->validate([
                'user_id' => 'required|exists:users,id',
                'tipe_denda' => 'required|in:kerusakan,hilang',
                'nominal_denda' => 'required|numeric|gt:0',
                'keterangan' => 'required|string',
                'book_id' => 'nullable|exists:books,id',
                'loan_id' => 'nullable|exists:peminjaman_buku,id',
            ]);

            $denda = Denda::create([
                'user_id' => $request->user_id,
                'book_id' => $request->book_id,
                'loan_id' => $request->loan_id,
                'tipe_denda' => $request->tipe_denda,
                'nominal_denda' => $request->nominal_denda,
                'keterangan' => $request->keterangan,
                'status_persetujuan' => 'pending',
                'status_pembayaran' => 'belum_bayar',
            ]);

            $user = User::find($request->user_id);
            DiscordHelper::sendNotification(
                "**Denda Baru**: {$user->name} - {$denda->getTipeLabel()} - Rp " . number_format($request->nominal_denda, 0, ',', '.'),
                "Pengajuan Denda Buku",
                16756479 // Orange
            );

            return redirect('/denda')->with('success', 'Denda berhasil diajukan!');
        }
        return view('404');
    }

    // ===== APPROVE DENDA =====
    public function approve(Request $request, $id)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $request->validate([
                'catatan_approval' => 'nullable|string',
            ]);

            $denda = Denda::find($id);
            if (!$denda) return response()->json(['error' => 'Denda tidak ditemukan'], 404);

            $denda->update([
                'status_persetujuan' => 'approved',
                'konfirmator_id' => session('id'),
                'tanggal_approval' => now(),
                'catatan_approval' => $request->catatan_approval,
            ]);

            DiscordHelper::sendNotification(
                "**Denda Disetujui**: {$denda->user->name} - Rp " . number_format($denda->nominal_denda, 0, ',', '.'),
                "Approval Denda",
                65280 // Green
            );

            return redirect('/denda')->with('success', 'Denda berhasil disetujui!');
        }
        return view('404');
    }

    // ===== REJECT DENDA =====
    public function reject(Request $request, $id)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $request->validate([
                'catatan_approval' => 'required|string',
            ]);

            $denda = Denda::find($id);
            if (!$denda) return response()->json(['error' => 'Denda tidak ditemukan'], 404);

            $denda->update([
                'status_persetujuan' => 'rejected',
                'konfirmator_id' => session('id'),
                'tanggal_approval' => now(),
                'catatan_approval' => $request->catatan_approval,
            ]);

            DiscordHelper::sendNotification(
                "**Denda Ditolak**: {$denda->user->name} - {$request->catatan_approval}",
                "Penolakan Denda",
                15158332 // Red
            );

            return redirect('/denda')->with('success', 'Denda berhasil ditolak!');
        }
        return view('404');
    }

    // ===== KONFIRMASI PEMBAYARAN DENDA =====
    public function confirmPayment(Request $request, $id)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $request->validate([
                'keterangan_pembayaran' => 'required|string|min:5',
            ]);

            $denda = Denda::find($id);
            if (!$denda) return response()->json(['error' => 'Denda tidak ditemukan'], 404);

            if ($denda->status_persetujuan !== 'approved') {
                return redirect('/denda')->with('error', 'Hanya denda yang disetujui yang bisa dikonfirmasi pembayarannya!');
            }

            $denda->update([
                'status_pembayaran' => 'sudah_bayar',
                'petugas_id' => session('id'),
                'tanggal_konfirmasi_bayar' => now(),
                'keterangan_pembayaran' => $request->keterangan_pembayaran,
            ]);

            DiscordHelper::sendNotification(
                "**Pembayaran Denda Dikonfirmasi**: {$denda->user->name} - Rp " . number_format($denda->nominal_denda, 0, ',', '.') . "\nKeterangan: {$request->keterangan_pembayaran}",
                "Konfirmasi Pembayaran Denda",
                65280 // Green
            );

            return redirect('/denda')->with('success', 'Pembayaran denda berhasil dikonfirmasi!');
        }
        return view('404');
    }

    // ===== DETAIL DENDA =====
    public function show($id)
    {
        if (session('id') > 0) {
            $denda = Denda::with('user', 'book', 'loan', 'konfirmator', 'petugas')->find($id);
            if (!$denda) return view('404');

            // Cek akses: admin/staff atau user yang punya denda
            if (session('level') != 5 && session('level') != 6 && $denda->user_id != session('id')) {
                return view('404');
            }

            return view('denda/show', compact('denda'));
        }
        return view('404');
    }

    // ===== HISTORY DENDA USER =====
    public function history()
    {
        if (session('id') > 0) {
            $denda = Denda::with('book', 'konfirmator', 'petugas')
                ->where('user_id', session('id'))
                ->orderBy('created_at', 'desc')
                ->get();

            return view('denda/history', compact('denda'));
        }
        return redirect('/login');
    }

    // ===== API: GET DATA DENDA (FOR DATATABLES) =====
    public function getData(Request $request)
    {
        if (session('id') > 0 && (session('level') == 5 || session('level') == 6)) {
            $denda = Denda::with('user', 'book', 'konfirmator', 'petugas')
                ->orderBy('created_at', 'desc');

            if ($request->status_persetujuan) {
                $denda = $denda->where('status_persetujuan', $request->status_persetujuan);
            }
            if ($request->status_pembayaran) {
                $denda = $denda->where('status_pembayaran', $request->status_pembayaran);
            }

            return response()->json($denda->get());
        }
        return response()->json(['error' => 'Unauthorized'], 403);
    }
}
