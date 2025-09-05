# RooCode PJT - メモリーバンクアプリケーション

Next.js 14とSupabaseを使用したメモとタスク管理アプリケーションです。

## 機能

- **メモ管理**: リッチテキストエディターを使用したメモの作成、編集、削除
- **タスク管理**: カンバン形式でのタスク管理（未着手、進行中、ブロック、完了）
- **認証**: Supabase Authを使用したユーザー認証
- **検索**: フルテキスト検索機能
- **タグ**: メモにタグを付けて整理
- **画像アップロード**: メモに画像を添付可能

## 技術スタック

- **フロントエンド**: Next.js 14, React 18, TypeScript
- **スタイリング**: Tailwind CSS
- **データベース**: Supabase (PostgreSQL)
- **認証**: Supabase Auth
- **エディター**: Tiptap
- **UI**: カスタムコンポーネント

## セットアップ

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd RooCode_PJT
```

### 2. 依存関係のインストール

```bash
npm install
```

### 3. 環境変数の設定

1. `env.example`をコピーして`.env.local`を作成
2. Supabaseプロジェクトの設定値を入力

```bash
cp env.example .env.local
```

`.env.local`ファイルに以下を設定：

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 4. Supabaseデータベースのセットアップ

1. Supabaseプロジェクトを作成
2. `db/init.sql`の内容をSupabaseのSQLエディターで実行
3. ストレージバケット`memory-bank`を作成（画像アップロード用）

### 5. 開発サーバーの起動

```bash
npm run dev
```

アプリケーションは http://localhost:3000 で起動します。

## プロジェクト構造

```
├── app/                    # Next.js App Router
│   ├── layout.tsx         # ルートレイアウト
│   ├── page.tsx           # ホームページ
│   ├── login/             # 認証ページ
│   └── memory-bank/       # メインアプリ
│       ├── notes/         # メモ管理
│       └── tasks/         # タスク管理
├── components/            # Reactコンポーネント
│   ├── AuthForm.tsx      # 認証フォーム
│   ├── Navigation.tsx    # ナビゲーション
│   ├── NoteEditor.tsx    # メモエディター
│   └── SearchBar.tsx     # 検索バー
├── lib/                  # ユーティリティ
│   ├── contexts/         # Reactコンテキスト
│   └── supabase/         # Supabaseクライアント
├── db/                   # データベーススキーマ
│   └── init.sql         # 初期化SQL
└── public/              # 静的ファイル
```

## データベーススキーマ

### memory_notes テーブル
- メモの情報を保存
- フルテキスト検索用のsearch_vectorカラムを含む

### memory_tasks テーブル
- タスクの情報を保存
- ステータス、優先度、進捗率などの管理

### memory_audit_logs テーブル
- 操作履歴の記録

## 開発

### 利用可能なスクリプト

- `npm run dev`: 開発サーバーを起動
- `npm run build`: プロダクションビルド
- `npm run start`: プロダクションサーバーを起動
- `npm run lint`: ESLintでコードをチェック

### コードスタイル

- TypeScriptを使用
- Tailwind CSSでスタイリング
- ESLintとPrettierでコードフォーマット

## ライセンス

このプロジェクトはMITライセンスの下で公開されています。
