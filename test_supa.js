import { createClient } from '@supabase/supabase-js';

const SUPABASE_URL = 'https://tforkhyixuutzitgeodg.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRmb3JraHlpeHV1dHppdGdlb2RnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc5NTczMDcsImV4cCI6MjA5MzUzMzMwN30.Xz-5DWbed2ylOekYJX6Q5-vI-p5wOvb6tsS_0HgD12c';

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

async function test() {
  const { data, error } = await supabase.from('products').select('*').limit(1);
  console.log("Data:", data);
  console.log("Error:", error);
}

test();
