@extends('layouts.app')

@section('content')
<div class="mb-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
    <div>
        <h1 class="text-2xl font-bold text-slate-800 dark:text-white">{{ __('Fine Details') }}</h1>
        <p class="text-slate-500 dark:text-slate-400">View and manage fine record</p>
    </div>
    <a href="{{ route('denda.index') }}" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg flex items-center gap-2 transition-colors">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        Back
    </a>
</div>

<!-- Content -->
<div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
    <!-- Main Card -->
    <div class="lg:col-span-2 space-y-6">
        <!-- General Information -->
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-6">
            <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-6">General Information</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Member</p>
                    <p class="text-base font-medium text-slate-800 dark:text-white">{{ $denda->user->name }}</p>
                    <p class="text-xs text-slate-500">{{ $denda->user->email }}</p>
                </div>

                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Fine Type</p>
                    <span class="inline-block px-3 py-1 rounded-full text-sm font-medium {{ $denda->tipe_denda === 'kerusakan' ? 'bg-orange-100 text-orange-700 dark:bg-orange-900/30 dark:text-orange-300' : 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' }}">
                        {{ $denda->getTipeLabel() }}
                    </span>
                </div>

                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Book</p>
                    <p class="text-base font-medium text-slate-800 dark:text-white">{{ $denda->book->judul ?? 'N/A' }}</p>
                </div>

                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Fine Amount</p>
                    <p class="text-lg font-bold text-indigo-600 dark:text-indigo-400">Rp {{ number_format($denda->nominal_denda, 0, ',', '.') }}</p>
                </div>
            </div>

            <div class="mt-6">
                <p class="text-sm text-slate-500 dark:text-slate-400 mb-2">Description</p>
                <p class="text-slate-700 dark:text-slate-300 bg-slate-50 dark:bg-slate-700/50 p-3 rounded-lg border border-slate-200 dark:border-slate-600">
                    {{ $denda->keterangan }}
                </p>
            </div>
        </div>

        <!-- Approval Status -->
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-6">
            <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-6">Approval Status</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-2">Status</p>
                    <span class="inline-block px-3 py-1 rounded-full text-sm font-medium 
                        {{ $denda->status_persetujuan === 'pending' ? 'bg-yellow-100 text-yellow-700 dark:bg-yellow-900/30 dark:text-yellow-300' : '' }}
                        {{ $denda->status_persetujuan === 'approved' ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' : '' }}
                        {{ $denda->status_persetujuan === 'rejected' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : '' }}
                    ">
                        {{ $denda->getStatusApprovalLabel() }}
                    </span>
                </div>

                @if($denda->konfirmator)
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Approved By</p>
                    <p class="text-base font-medium text-slate-800 dark:text-white">{{ $denda->konfirmator->name }}</p>
                </div>
                @endif

                @if($denda->tanggal_approval)
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Approval Date</p>
                    <p class="text-base text-slate-700 dark:text-slate-300">{{ $denda->tanggal_approval->format('d M Y H:i') }}</p>
                </div>
                @endif

                @if($denda->catatan_approval)
                <div class="md:col-span-2">
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-2">Approval Notes</p>
                    <p class="text-slate-700 dark:text-slate-300 bg-slate-50 dark:bg-slate-700/50 p-3 rounded-lg border border-slate-200 dark:border-slate-600">
                        {{ $denda->catatan_approval }}
                    </p>
                </div>
                @endif
            </div>
        </div>

        <!-- Payment Status -->
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-6">
            <h2 class="text-lg font-bold text-slate-800 dark:text-white mb-6">Payment Status</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-2">Status</p>
                    <span class="inline-block px-3 py-1 rounded-full text-sm font-medium {{ $denda->status_pembayaran === 'belum_bayar' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' }}">
                        {{ $denda->getStatusPembayaranLabel() }}
                    </span>
                </div>

                @if($denda->petugas)
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Confirmed By (Officer)</p>
                    <p class="text-base font-medium text-slate-800 dark:text-white">{{ $denda->petugas->name }}</p>
                    <p class="text-xs text-slate-500">{{ $denda->petugas->email }}</p>
                </div>
                @endif

                @if($denda->tanggal_konfirmasi_bayar)
                <div>
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-1">Confirmation Date</p>
                    <p class="text-base text-slate-700 dark:text-slate-300">{{ $denda->tanggal_konfirmasi_bayar->format('d M Y H:i') }}</p>
                </div>
                @endif

                @if($denda->keterangan_pembayaran)
                <div class="md:col-span-2">
                    <p class="text-sm text-slate-500 dark:text-slate-400 mb-2">Payment Details</p>
                    <p class="text-slate-700 dark:text-slate-300 bg-slate-50 dark:bg-slate-700/50 p-3 rounded-lg border border-slate-200 dark:border-slate-600 whitespace-pre-wrap">
                        {{ $denda->keterangan_pembayaran }}
                    </p>
                </div>
                @endif
            </div>
        </div>
    </div>

    <!-- Sidebar -->
    <div class="lg:col-span-1">
        <!-- Status Summary -->
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-6 mb-6">
            <h3 class="text-lg font-bold text-slate-800 dark:text-white mb-4">Status Summary</h3>
            
            <div class="space-y-4">
                <!-- Approval -->
                <div>
                    <div class="flex items-center justify-between mb-2">
                        <span class="text-sm font-medium text-slate-600 dark:text-slate-400">Approval</span>
                        <span class="text-xs px-2 py-1 rounded-full 
                            {{ $denda->status_persetujuan === 'pending' ? 'bg-yellow-100 text-yellow-700 dark:bg-yellow-900/30 dark:text-yellow-300' : '' }}
                            {{ $denda->status_persetujuan === 'approved' ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' : '' }}
                            {{ $denda->status_persetujuan === 'rejected' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : '' }}
                        ">
                            {{ $denda->getStatusApprovalLabel() }}
                        </span>
                    </div>
                    <div class="w-full bg-slate-200 dark:bg-slate-700 rounded-full h-2">
                        <div class="bg-indigo-600 h-2 rounded-full" style="width: {{ $denda->status_persetujuan === 'approved' ? '100' : ($denda->status_persetujuan === 'pending' ? '50' : '0') }}%"></div>
                    </div>
                </div>

                <!-- Payment -->
                <div>
                    <div class="flex items-center justify-between mb-2">
                        <span class="text-sm font-medium text-slate-600 dark:text-slate-400">Payment</span>
                        <span class="text-xs px-2 py-1 rounded-full {{ $denda->status_pembayaran === 'belum_bayar' ? 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-300' : 'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-300' }}">
                            {{ $denda->getStatusPembayaranLabel() }}
                        </span>
                    </div>
                    <div class="w-full bg-slate-200 dark:bg-slate-700 rounded-full h-2">
                        <div class="bg-indigo-600 h-2 rounded-full" style="width: {{ $denda->status_pembayaran === 'sudah_bayar' ? '100' : '0' }}%"></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Timeline -->
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 p-6">
            <h3 class="text-lg font-bold text-slate-800 dark:text-white mb-4">Timeline</h3>
            
            <div class="space-y-4">
                <!-- Created -->
                <div class="flex gap-3">
                    <div class="flex flex-col items-center">
                        <div class="w-4 h-4 bg-indigo-600 rounded-full"></div>
                        <div class="w-0.5 h-12 bg-slate-300 dark:bg-slate-600 my-1"></div>
                    </div>
                    <div>
                        <p class="text-sm font-medium text-slate-800 dark:text-white">Created</p>
                        <p class="text-xs text-slate-500">{{ $denda->created_at->format('d M Y H:i') }}</p>
                    </div>
                </div>

                <!-- Approval -->
                <div class="flex gap-3">
                    <div class="flex flex-col items-center">
                        <div class="w-4 h-4 {{ $denda->tanggal_approval ? 'bg-emerald-600' : 'bg-slate-300 dark:bg-slate-600' }} rounded-full"></div>
                        @if($denda->tanggal_approval)
                        <div class="w-0.5 h-12 bg-slate-300 dark:bg-slate-600 my-1"></div>
                        @endif
                    </div>
                    <div>
                        <p class="text-sm font-medium text-slate-800 dark:text-white">Approval</p>
                        <p class="text-xs text-slate-500">{{ $denda->tanggal_approval ? $denda->tanggal_approval->format('d M Y H:i') : 'Pending...' }}</p>
                    </div>
                </div>

                <!-- Payment Confirmation -->
                <div class="flex gap-3">
                    <div class="flex flex-col items-center">
                        <div class="w-4 h-4 {{ $denda->tanggal_konfirmasi_bayar ? 'bg-emerald-600' : 'bg-slate-300 dark:bg-slate-600' }} rounded-full"></div>
                    </div>
                    <div>
                        <p class="text-sm font-medium text-slate-800 dark:text-white">Payment Confirmed</p>
                        <p class="text-xs text-slate-500">{{ $denda->tanggal_konfirmasi_bayar ? $denda->tanggal_konfirmasi_bayar->format('d M Y H:i') : 'Pending...' }}</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
