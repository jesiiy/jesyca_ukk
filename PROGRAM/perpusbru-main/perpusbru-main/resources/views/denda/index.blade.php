@extends('layouts.app')

@section('content')
<div class="mb-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
    <div>
        <h1 class="text-2xl font-bold text-slate-800 dark:text-white">{{ __('Fine Management') }}</h1>
        <p class="text-slate-500 dark:text-slate-400">{{ __('Manage damage/loss penalties for books') }}</p>
    </div>
    
    @if (app(\App\Helpers\PermissionHelper::class)->hasPermission('buku.create'))
    <a href="{{ route('denda.create') }}" class="bg-indigo-600 hover:bg-indigo-700 text-white font-medium py-2 px-4 rounded-lg flex items-center gap-2 transition-colors shadow-lg shadow-indigo-600/20">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
        </svg>
        {{ __('Create New Fine') }}
    </a>
    @endif
</div>

<!-- Filter -->
<div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-4 mb-6">
    <form method="GET" action="{{ route('denda.index') }}" class="grid grid-cols-1 md:grid-cols-5 gap-4">
        <!-- Search -->
        <input type="text" name="search" placeholder="Search member..." value="{{ request('search') }}" 
            class="bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
        
        <!-- Filter Tipe -->
        <select name="tipe_denda" class="bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
            <option value="">All Types</option>
            <option value="kerusakan" {{ request('tipe_denda') === 'kerusakan' ? 'selected' : '' }}>Damage</option>
            <option value="hilang" {{ request('tipe_denda') === 'hilang' ? 'selected' : '' }}>Lost</option>
        </select>

        <!-- Filter Status Persetujuan -->
        <select name="status_persetujuan" class="bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
            <option value="">All Approval Status</option>
            <option value="pending" {{ request('status_persetujuan') === 'pending' ? 'selected' : '' }}>Pending</option>
            <option value="approved" {{ request('status_persetujuan') === 'approved' ? 'selected' : '' }}>Approved</option>
            <option value="rejected" {{ request('status_persetujuan') === 'rejected' ? 'selected' : '' }}>Rejected</option>
        </select>

        <!-- Filter Status Pembayaran -->
        <select name="status_pembayaran" class="bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
            <option value="">All Payment Status</option>
            <option value="belum_bayar" {{ request('status_pembayaran') === 'belum_bayar' ? 'selected' : '' }}>Not Paid</option>
            <option value="sudah_bayar" {{ request('status_pembayaran') === 'sudah_bayar' ? 'selected' : '' }}>Paid</option>
        </select>

        <button type="submit" class="bg-indigo-600 hover:bg-indigo-700 text-white font-medium rounded-lg transition-colors">Filter</button>
    </form>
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
        <div class="text-2xl font-bold text-blue-700 dark:text-blue-300">{{ $denda->where('status_pembayaran', 'belum_bayar')->count() }}</div>
    </div>

    <div class="bg-gradient-to-br from-green-50 to-green-100 dark:from-green-900/20 dark:to-green-800/20 rounded-xl p-4 border border-green-200 dark:border-green-800">
        <div class="text-green-600 dark:text-green-400 text-sm font-medium">Paid</div>
        <div class="text-2xl font-bold text-green-700 dark:text-green-300">{{ $denda->where('status_pembayaran', 'sudah_bayar')->count() }}</div>
    </div>
</div>

<!-- Table -->
<div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <thead class="bg-slate-50 dark:bg-slate-900/50 text-slate-500 dark:text-slate-400 text-xs uppercase tracking-wide">
                <tr>
                    <th class="p-4 font-medium">Member</th>
                    <th class="p-4 font-medium">Book</th>
                    <th class="p-4 font-medium">Type</th>
                    <th class="p-4 font-medium">Nominal</th>
                    <th class="p-4 font-medium">Approval</th>
                    <th class="p-4 font-medium">Payment</th>
                    <th class="p-4 font-medium text-center">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-slate-200 dark:divide-slate-700">
                @forelse($denda as $item)
                <tr class="hover:bg-slate-50 dark:hover:bg-slate-700/50 transition-colors">
                    <td class="p-4">
                        <div class="font-medium text-slate-800 dark:text-white">{{ $item->user->name }}</div>
                        <div class="text-xs text-slate-500">{{ $item->user->email }}</div>
                    </td>
                    <td class="p-4">
                        {{ $item->book->judul ?? '-' }}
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
                            <a href="{{ route('denda.show', $item->id) }}" class="p-2 text-slate-400 hover:text-indigo-500 dark:hover:text-indigo-400 transition-colors" title="View">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                                </svg>
                            </a>

                            @if ($item->status_persetujuan === 'pending')
                            <button onclick="openApproveModal({{ $item->id }})" class="p-2 text-slate-400 hover:text-emerald-500 dark:hover:text-emerald-400 transition-colors" title="Approve">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                            </button>
                            <button onclick="openRejectModal({{ $item->id }})" class="p-2 text-slate-400 hover:text-red-500 dark:hover:text-red-400 transition-colors" title="Reject">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                            </button>
                            @elseif ($item->status_persetujuan === 'approved' && $item->status_pembayaran === 'belum_bayar')
                            <button onclick="openConfirmPaymentModal({{ $item->id }})" class="p-2 text-slate-400 hover:text-blue-500 dark:hover:text-blue-400 transition-colors" title="Confirm Payment">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                            </button>
                            @endif
                        </div>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="7" class="p-8 text-center text-slate-500">
                        No fines found.
                    </td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<!-- Approve Modal -->
<div id="approveModal" class="fixed inset-0 z-50 hidden" role="dialog" aria-modal="true">
    <div class="fixed inset-0 bg-slate-900/80 backdrop-blur-sm" onclick="closeApproveModal()"></div>
    <div class="flex min-h-full items-center justify-center p-4 text-center">
        <div class="relative transform rounded-2xl bg-white dark:bg-slate-800 text-left shadow-xl sm:w-full sm:max-w-md border border-slate-200 dark:border-slate-700">
            <div class="px-6 py-4 border-b border-slate-200 dark:border-slate-700 flex items-center justify-between">
                <h3 class="text-lg font-semibold text-slate-800 dark:text-white">Approve Fine</h3>
                <button onclick="closeApproveModal()" class="text-slate-400 hover:text-slate-600 dark:hover:text-white">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
            <form id="approveForm" method="POST" action="">
                @csrf
                <div class="p-6 space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">Notes (Optional)</label>
                        <textarea name="catatan_approval" rows="3" 
                            class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2 px-3 transition-colors"
                            placeholder="Add notes about this approval..."></textarea>
                    </div>
                </div>
                <div class="bg-slate-50 dark:bg-slate-800/50 px-6 py-4 flex flex-row-reverse gap-3 border-t border-slate-200 dark:border-slate-700">
                    <button type="submit" class="bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-2 px-4 rounded-lg">Approve</button>
                    <button type="button" onclick="closeApproveModal()" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Reject Modal -->
<div id="rejectModal" class="fixed inset-0 z-50 hidden" role="dialog" aria-modal="true">
    <div class="fixed inset-0 bg-slate-900/80 backdrop-blur-sm" onclick="closeRejectModal()"></div>
    <div class="flex min-h-full items-center justify-center p-4 text-center">
        <div class="relative transform rounded-2xl bg-white dark:bg-slate-800 text-left shadow-xl sm:w-full sm:max-w-md border border-slate-200 dark:border-slate-700">
            <div class="px-6 py-4 border-b border-slate-200 dark:border-slate-700 flex items-center justify-between">
                <h3 class="text-lg font-semibold text-slate-800 dark:text-white">Reject Fine</h3>
                <button onclick="closeRejectModal()" class="text-slate-400 hover:text-slate-600 dark:hover:text-white">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
            <form id="rejectForm" method="POST" action="">
                @csrf
                <div class="p-6 space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">Reason for Rejection *</label>
                        <textarea name="catatan_approval" rows="3" required
                            class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2 px-3 transition-colors"
                            placeholder="Explain why you're rejecting this fine..."></textarea>
                    </div>
                </div>
                <div class="bg-slate-50 dark:bg-slate-800/50 px-6 py-4 flex flex-row-reverse gap-3 border-t border-slate-200 dark:border-slate-700">
                    <button type="submit" class="bg-red-600 hover:bg-red-700 text-white font-bold py-2 px-4 rounded-lg">Reject</button>
                    <button type="button" onclick="closeRejectModal()" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Confirm Payment Modal -->
<div id="confirmPaymentModal" class="fixed inset-0 z-50 hidden" role="dialog" aria-modal="true">
    <div class="fixed inset-0 bg-slate-900/80 backdrop-blur-sm" onclick="closeConfirmPaymentModal()"></div>
    <div class="flex min-h-full items-center justify-center p-4 text-center">
        <div class="relative transform rounded-2xl bg-white dark:bg-slate-800 text-left shadow-xl sm:w-full sm:max-w-md border border-slate-200 dark:border-slate-700">
            <div class="px-6 py-4 border-b border-slate-200 dark:border-slate-700 flex items-center justify-between">
                <h3 class="text-lg font-semibold text-slate-800 dark:text-white">Confirm Payment</h3>
                <button onclick="closeConfirmPaymentModal()" class="text-slate-400 hover:text-slate-600 dark:hover:text-white">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
            <form id="confirmPaymentForm" method="POST" action="">
                @csrf
                <div class="p-6 space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">Payment Details *</label>
                        <textarea name="keterangan_pembayaran" rows="4" required
                            class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2 px-3 transition-colors"
                            placeholder="Record payment details (transfer proof, date, method, reference number, etc.)..."></textarea>
                        <p class="text-xs text-slate-500 dark:text-slate-400 mt-1">Include: proof of transfer, date, method, and reference number</p>
                    </div>
                </div>
                <div class="bg-slate-50 dark:bg-slate-800/50 px-6 py-4 flex flex-row-reverse gap-3 border-t border-slate-200 dark:border-slate-700">
                    <button type="submit" class="bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-2 px-4 rounded-lg">Confirm Payment</button>
                    <button type="button" onclick="closeConfirmPaymentModal()" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function openApproveModal(id) {
    document.getElementById('approveForm').action = `/denda/${id}/approve`;
    document.getElementById('approveModal').classList.remove('hidden');
}

function closeApproveModal() {
    document.getElementById('approveModal').classList.add('hidden');
}

function openRejectModal(id) {
    document.getElementById('rejectForm').action = `/denda/${id}/reject`;
    document.getElementById('rejectModal').classList.remove('hidden');
}

function closeRejectModal() {
    document.getElementById('rejectModal').classList.add('hidden');
}

function openConfirmPaymentModal(id) {
    document.getElementById('confirmPaymentForm').action = `/denda/${id}/confirm-payment`;
    document.getElementById('confirmPaymentModal').classList.remove('hidden');
}

function closeConfirmPaymentModal() {
    document.getElementById('confirmPaymentModal').classList.add('hidden');
}
</script>
@endsection
