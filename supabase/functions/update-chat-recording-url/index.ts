// import { serve } from "https://deno.land/std@0.148.0/http/server.ts";
// import { createClient } from "https://esm.sh/@supabase/supabase-js";

// serve(async (req) => {
//   try {
//     const { file_name, chat_session_id } = await req.json();

//     const supabase = createClient(
//       Deno.env.get("SUPABASE_URL")!,
//       Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
//     );
    
//     const fileUrl = `https://tivyqgztrevrdprqgwpq.supabase.co/storage/v1/object/public/recordings/${file_name}`;
//     // `https://your-supabase-storage-url.com/recordings/${file_name}`;
//     // https://tivyqgztrevrdprqgwpq.supabase.co/storage/v1/s3
//     const { error } = await supabase
//       .from("coffee_chat_sessions")
//       .update({ recording_url: fileUrl })
//       .eq("id", chat_session_id);

//     if (error) throw error;

//     return new Response(
//       JSON.stringify({ success: true, file_url: fileUrl }),
//       { status: 200 }
//     );
//   } catch (error) {
//     return new Response(
//       JSON.stringify({ success: false, error: error.message }),
//       { status: 500 }
//     );
//   }
// });

// // Follow this setup guide to integrate the Deno language server with your editor:
// // https://deno.land/manual/getting_started/setup_your_environment
// // This enables autocomplete, go to definition, etc.

// // Setup type definitions for built-in Supabase Runtime APIs
// import "jsr:@supabase/functions-js/edge-runtime.d.ts"

// console.log("Hello from Functions!")

// Deno.serve(async (req) => {
//   const { name } = await req.json()
//   const data = {
//     message: `Hello ${name}!`,
//   }

//   return new Response(
//     JSON.stringify(data),
//     { headers: { "Content-Type": "application/json" } },
//   )
// })

// /* To invoke locally:

//   1. Run `supabase start` (see: https://supabase.com/docs/reference/cli/supabase-start)
//   2. Make an HTTP request:

//   curl -i --location --request POST 'http://127.0.0.1:54321/functions/v1/update-chat-recording-url' \
//     --header 'Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0' \
//     --header 'Content-Type: application/json' \
//     --data '{"name":"Functions"}'

// */
