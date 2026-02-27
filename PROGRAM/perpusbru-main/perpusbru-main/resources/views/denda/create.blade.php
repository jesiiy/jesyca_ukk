@extends('layouts.app')

@section('content')
<div class="mb-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
    <div>
        <h1 class="text-2xl font-bold text-slate-800 dark:text-white">{{ __('Create New Fine') }}</h1>
        <p class="text-slate-500 dark:text-slate-400">{{ __('Record a new fine for damage or loss') }}</p>
    </div>
    <a href="{{ route('denda.index') }}" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-4 rounded-lg flex items-center gap-2 transition-colors">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        Back
    </a>
</div>

<!-- Form -->
<div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg border border-slate-200 dark:border-slate-700 overflow-hidden">
    <form method="POST" action="{{ route('denda.store') }}" class="space-y-6 p-6">
        @csrf

        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Member Selection -->
            <div>
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Member / User <span class="text-red-500">*</span>
                </label>
                <select name="user_id" required 
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
                    <option value="">-- Select Member --</option>
                    @foreach($users as $user)
                        <option value="{{ $user->id }}">{{ $user->name }} ({{ $user->email }})</option>
                    @endforeach
                </select>
                @error('user_id')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>

            <!-- Fine Type -->
            <div>
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Fine Type <span class="text-red-500">*</span>
                </label>
                <select name="tipe_denda" required 
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
                    <option value="">-- Select Type --</option>
                    <option value="kerusakan">Damage (Kerusakan)</option>
                    <option value="hilang">Lost (Hilang)</option>
                </select>
                @error('tipe_denda')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>

            <!-- Book (Optional) -->
            <div>
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Book (Optional)
                </label>
                <select name="book_id" 
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
                    <option value="">-- Select Book --</option>
                    @foreach($books as $book)
                        <option value="{{ $book->id }}">{{ $book->judul }}</option>
                    @endforeach
                </select>
            </div>

            <!-- Loan (Optional) -->
            <div>
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Loan Record (Optional)
                </label>
                <select name="loan_id" 
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors">
                    <option value="">-- Select Loan --</option>
                    @foreach($loans as $loan)
                        <option value="{{ $loan->id }}">{{ $loan->user->name }} - {{ $loan->book->judul }}</option>
                    @endforeach
                </select>
            </div>

            <!-- Fine Amount -->
            <div>
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Fine Amount (Rp) <span class="text-red-500">*</span>
                </label>
                <input type="number" name="nominal_denda" required min="1" step="1"
                    value="{{ old('nominal_denda') }}"
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors"
                    placeholder="Enter amount in Rupiah">
                @error('nominal_denda')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>

            <!-- Description -->
            <div class="md:col-span-2">
                <label class="block text-sm font-medium text-slate-500 dark:text-slate-400 mb-2">
                    Description <span class="text-red-500">*</span>
                </label>
                <textarea name="keterangan" required rows="4"
                    class="w-full bg-slate-100 dark:bg-slate-700 border-transparent focus:border-indigo-500 focus:ring-2 focus:ring-indigo-500 rounded-lg text-slate-900 dark:text-white py-2.5 px-4 transition-colors"
                    placeholder="Detail description of the damage or loss...">{{ old('keterangan') }}</textarea>
                @error('keterangan')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>
        </div>

        <!-- Buttons -->
        <div class="flex flex-row-reverse gap-3 border-t border-slate-200 dark:border-slate-700 pt-6">
            <button type="submit" class="bg-indigo-600 hover:bg-indigo-700 text-white font-bold py-2 px-6 rounded-lg transition-colors shadow-lg shadow-indigo-600/20">
                Create Fine
            </button>
            <a href="{{ route('denda.index') }}" class="bg-slate-200 dark:bg-slate-700 hover:bg-slate-300 dark:hover:bg-slate-600 text-slate-800 dark:text-white font-medium py-2 px-6 rounded-lg transition-colors">
                Cancel
            </a>
        </div>
    </form>
</div>
@endsection
