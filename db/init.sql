-- 拡張機能の有効化
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- メモリノートテーブル
CREATE TABLE IF NOT EXISTS memory_notes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users ON DELETE CASCADE,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    search_vector TSVECTOR GENERATED ALWAYS AS (
        to_tsvector('english', title || ' ' || content)
    ) STORED
);

-- メモリタスクテーブル
CREATE TYPE task_status AS ENUM ('open', 'doing', 'blocked', 'done');
CREATE TYPE task_priority AS ENUM ('low', 'medium', 'high');

CREATE TABLE IF NOT EXISTS memory_tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users ON DELETE CASCADE,
    title TEXT NOT NULL,
    description JSONB,
    status task_status DEFAULT 'open',
    priority task_priority DEFAULT 'medium',
    assignee UUID REFERENCES auth.users,
    due_date TIMESTAMP WITH TIME ZONE,
    progress SMALLINT CHECK (progress BETWEEN 0 AND 100),
    parent_task_id UUID REFERENCES memory_tasks ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- タスクリンクテーブル
CREATE TABLE IF NOT EXISTS memory_task_links (
    task_id UUID REFERENCES memory_tasks ON DELETE CASCADE,
    related_task_id UUID REFERENCES memory_tasks ON DELETE CASCADE,
    PRIMARY KEY (task_id, related_task_id)
);

-- 監査ログテーブル
CREATE TABLE IF NOT EXISTS memory_audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users ON DELETE SET NULL,
    action_type TEXT NOT NULL,
    target_id UUID,
    target_table TEXT,
    changes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- RLSポリシー
ALTER TABLE memory_notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE memory_tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE memory_task_links ENABLE ROW LEVEL SECURITY;

-- メモノート用ポリシー
CREATE POLICY "ユーザーは自身のメモを管理可能" 
ON memory_notes 
FOR ALL 
USING (user_id = auth.uid());

-- タスク用ポリシー
CREATE POLICY "ユーザーは自身のタスクを管理可能"
ON memory_tasks
FOR ALL
USING (user_id = auth.uid());

-- インデックス
CREATE INDEX idx_memory_notes_search ON memory_notes USING GIN(search_vector);
CREATE INDEX idx_memory_tasks_due_date ON memory_tasks(due_date);