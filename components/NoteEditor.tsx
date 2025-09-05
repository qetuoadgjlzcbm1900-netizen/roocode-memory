'use client'
import { useEditor, EditorContent } from '@tiptap/react'
import StarterKit from '@tiptap/starter-kit'
import Image from '@tiptap/extension-image'
import { supabase } from '@/lib/supabase/client'
import { useState } from 'react'

export default function NoteEditor({
  initialContent = '',
  onUpdate
}: {
  initialContent?: string
  onUpdate: (content: string) => void
}) {
  const [uploading, setUploading] = useState(false)

  const editor = useEditor({
    extensions: [
      StarterKit,
      Image
    ],
    content: initialContent,
    onUpdate: ({ editor }) => {
      onUpdate(editor.getHTML())
    }
  })

  const handleImageUpload = async (file: File) => {
    setUploading(true)
    try {
      const { data, error } = await supabase.storage
        .from('memory-bank')
        .upload(`images/${Date.now()}-${file.name}`, file)

      if (error) throw error
      
      if (data?.path) {
        const url = `${process.env.NEXT_PUBLIC_SUPABASE_URL}/storage/v1/object/public/memory-bank/${data.path}`
        editor?.chain().focus().setImage({ src: url }).run()
      }
    } catch (error) {
      console.error('Upload failed:', error)
    } finally {
      setUploading(false)
    }
  }

  return (
    <div className="border rounded-lg p-4">
      <div className="flex gap-2 mb-4">
        <button
          type="button"
          onClick={() => editor?.chain().focus().toggleBold().run()}
          className={`px-2 py-1 ${editor?.isActive('bold') ? 'bg-gray-200' : ''}`}
          aria-label="太字"
        >
          B
        </button>
        <label className="flex items-center gap-2">
          <span className="sr-only">画像をアップロード</span>
          <input
            type="file"
            accept="image/*"
            onChange={(e) => {
              const file = e.target.files?.[0]
              if (file) handleImageUpload(file)
            }}
            disabled={uploading}
            className="block w-full text-sm text-gray-500
              file:mr-4 file:py-2 file:px-4
              file:rounded-full file:border-0
              file:text-sm file:font-semibold
              file:bg-blue-50 file:text-blue-700
              hover:file:bg-blue-100"
          />
        </label>
      </div>
      <EditorContent editor={editor} className="min-h-[200px] prose max-w-none" />
    </div>
  )
}