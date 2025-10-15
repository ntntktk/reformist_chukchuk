// import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
// import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
// import { supabaseUrl, supabaseAnonKey, firebaseServerKey } from "./config.ts";

// const supabase = createClient(supabaseUrl, supabaseAnonKey);

// serve(async (req) => {
//   try {
//     const { user_id, title, message } = await req.json();

//     // 🔹 사용자 FCM 토큰 가져오기
//     const { data, error } = await supabase
//       .from("user_tokens")
//       .select("fcm_token")
//       .eq("user_id", user_id)
//       .single();

//     if (error || !data?.fcm_token) {
//       return new Response(JSON.stringify({ error: "No FCM Token found" }), {
//         status: 400,
//       });
//     }

//     const fcmToken = data.fcm_token;

//     // 🔹 Firebase Cloud Messaging (FCM) 요청
//     const fcmResponse = await fetch("https://fcm.googleapis.com/fcm/send", {
//       method: "POST",
//       headers: {
//         "Authorization": `key=${firebaseServerKey}`,
//         "Content-Type": "application/json",
//       },
//       body: JSON.stringify({
//         to: fcmToken,
//         notification: {
//           title: title,
//           body: message,
//           sound: "default",
//         },
//       }),
//     });

//     const fcmResult = await fcmResponse.json();
//     return new Response(JSON.stringify({ success: true, fcmResult }), {
//       status: 200,
//     });
//   } catch (error) {
//     return new Response(JSON.stringify({ error: error.message }), {
//       status: 500,
//     });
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

//   curl -i --location --request POST 'http://127.0.0.1:54321/functions/v1/sendNotification' \
//     --header 'Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0' \
//     --header 'Content-Type: application/json' \
//     --data '{"name":"Functions"}'

// */
