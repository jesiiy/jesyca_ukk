@extends('layouts.app')

@section('content')
<div class="mb-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
    <div>
        <h1 class="text-2xl font-bold text-slate-800 dark:text-white">{{ __('My Fine History') }}</h1>
        <p class="text-slate-500 dark:text-slate-400">{{ __('View all fines issued to you') }}</p>
    </div>
    <a href="/home" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg flex items-center gap-2 transition-colors">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        Back
    </a>
</div>

<!-- Statistics -->
<div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
    <div class="bg-gradient-to-br from-yellow-50 to-yellow-100 dark:from-yellow-900/20 dark:to-yellow-800/20 rounded-xl p-4 border border-yellow-200 dark:border-yellow-800">
        <div class="text-yellow-600 dark:text-yellow-400 text-sm font-medium">Pending Approval</div>
        <div class="text-2xl font-bold text-yellow-700 dark:text-yellow-300">{{ $denda->where('status_persetujuan', 'pending')->count() }}</div>
    </div>

    <div class="bg-gradient-to-br from-emerald-50 to-emerald-100 dark:from-emerald-900/20 dark:to-emerald-800/20 rounded-xl p-4 border border-emerald-200 dark:border-emerald-800">
        <div class="text-emerald-600 dark:text-emerald-400 text-sm font-medium">Approved</div>
        <div class="text-2xl font-bold text-emerald-700 dark:text-emerald-300">{{ $denda->where('status_persetujuan', 'approved')->count() }}</div>
    </div>

    <div class="bg-gradient-to-br from-blue-50 to-blue-100 dark:from-blue-900/20 dark:to-blue-800/20 rounded-xl p-4 border border-blue-200 dark:border-blue-800">
        <div class="text-blue-600 dark:text-blue-400 text-sm font-medium">Not Paid</div>
        <div class="text-2xl font-bold text-blue-700 dark:text-blue-300">Rp {{ number_format($denda->where('status_pembayaran', 'belum_bayar')->sum('nominal_denda'), 0, ',', '.') }}</div>
    </div>

    <div class="bg-gradient-to-br from-green-50 to-green-100 dark:from-green-900/20 dark:to-green-800/20 rounded-xl p-4 border border-green-200 dark:border-green-800">
        <div class="text-green-600 dark:text-green-400 text-sm font-medium">Total Paid</div>
        <div class="text-2xl font-bold text-green-700 dark:text-green-300">Rp {{ number_format($denda->where('status_pembayaran', 'sudah_bayar')->sum('nominal_denda'), 0, ',', '.') }}</div>
    </div>
</div>

<!-- Table -->
<div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <thead class="bg-slate-50 dark:bg-slate-900/50 text-slate-500 dark:text-slate-400 text-xs uppercase tracking-wide">
                <tr>
                    <th class="p-4 font-medium">Date</th>
                    <th class="p-4 font-medium">Book</th>
                    <th class="p-4 font-medium">Type</th>
                    <th class="p-4 font-medium">Amount</th>
                    <th class="p-4 font-medium">Approval</th>
                    <th class="p-4 font-medium">Payment</th>
                    <th class="p-4 font-medium text-center">Action</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                @forelse($denda as $item)
                <tr class="hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-colors">
                    <td class="p-4 text-slate-600 dark:text-slate-300 text-sm">
                        {{ $item->created_at->format('d M Y') }}
                    </td>
                    <td class="p-4">
                        <div class="font-medium text-slate-800 dark:text-white">{{ $item->book->judul ?? 'General' }}</div>
                    </td>
                    <td class="p-4">
                        <span class="px-2 py-1 rounded text-xs font-medium {{ $item->tipe_denda === 'kerusakan' ? 'bg-orange-100 text-orange-700 dark:bg-orange-900/30 dark:text-orange-300' : 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' }}">
                            {{ $item->getTipeLabel() }}
                        </span>
                    </td>
                    <td class="p-4 font-medium text-slate-800 dark:text-white">
                        Rp {{ number_format($item->nominal_denda, 0, ',', '.') }}
                    </td>
                    <td class="p-4">
                        <span class="px-2 py-1 rounded text-xs font-medium 
                            {{ $item->status_persetujuan === 'pending' ? 'bg-yellow-100 text-yellow-700 dark:bg-yellow-900/30 dark:text-yellow-300' : '' }}
                            {{ $item->status_persetujuan === 'approved' ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' : '' }}
                            {{ $item->status_persetujuan === 'rejected' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : '' }}
                        ">
                            {{ $item->getStatusApprovalLabel() }}
                        </span>
                    </td>
                    <td class="p-4">
                        <span class="px-2 py-1 rounded text-xs font-medium {{ $item->status_pembayaran === 'belum_bayar' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' }}">
                            {{ $item->getStatusPembayaranLabel() }}
                        </span>
                    </td>
                    <td class="p-4">
                        <div class="flex items-center justify-center gap-2">
                            <a href="{{ route('denda.show', $item->id) }}" class="p-2 text-slate-400 hover:text-indigo-500 dark:hover:text-indigo-400 transition-colors" title="View Details">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                                </svg>
                            </a>
                        </div>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="7" class="p-8 text-center text-slate-500">
                        <div class="flex flex-col items-center gap-2">
                            <svg class="w-12 h-12 text-slate-300 dark:text-slate-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                            <p>You don't have any fines. Great job!</p>
                        </div>
                    </td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<!-- Information Panel -->
<div class="mt-6 bg-blue-50 dark:bg-blue-900/20 border border-blue-200 dark:border-blue-800 rounded-xl p-4">
    <div class="flex gap-3">
        <svg class="w-6 h-6 text-blue-600 dark:text-blue-400 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
        <div>
            <h3 class="font-medium text-blue-900 dark:text-blue-300">Fine Status Explanation</h3>
            <ul class="text-sm text-blue-800 dark:text-blue-400 mt-2 space-y-1">
                <li><strong>Pending Approval:</strong> Your fine is waiting for admin approval.</li>
                <li><strong>Approved:</strong> Your fine has been approved. Please make payment as soon as possible.</li>
                <li><strong>Rejected:</strong> Your fine has been rejected. Check the details for more information.</li>
                <li><strong>Not Paid:</strong> Payment is still pending. Contact the officer for payment details.</li>
                <li><strong>Paid:</strong> Payment has been confirmed. Thank you!</li>
            </ul>
        </div>
    </div>
</div>
@endsection
