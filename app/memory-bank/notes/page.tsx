import { createClient } from '@/lib/supabase/client'
import NoteEditor from '@/components/NoteEditor'

export default async function NotesPage() {
  const supabase = createClient()
  const { data: notes } = await supabase
    .from('memory_notes')
    .select('*')
    .order('created_at', { ascending: false })

  return (
    <div className="p-6 max-w-4xl mx-auto">
      <h1 className="text-2xl font-bold mb-6">メモリーバンク</h1>
      <NoteEditor />
      
      <div className="mt-8 space-y-4">
        {notes?.map(note => (
          <div key={note.id} className="p-4 border rounded-lg hover:bg-gray-50">
            <h2 className="text-lg font-semibold">{note.title}</h2>
            <p className="text-gray-600 mt-2">{note.content}</p>
            <div className="mt-2 flex gap-2">
              {note.tags?.map(tag => (
                <span key={tag} className="px-2 py-1 bg-blue-100 text-blue-800 text-sm rounded-full">
                  {tag}
                </span>
              ))}
            </div>
          </div>
        ))}
      </div>
    </div>
  )
}