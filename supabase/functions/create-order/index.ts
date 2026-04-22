import "@supabase/functions-js/edge-runtime.d.ts"
import { createClient } from 'npm:@supabase/supabase-js@2'

Deno.serve(async (req) => {
  const supabase = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_ANON_KEY')!,
    { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
  )

  const [{ data: orderId, error }, { data: customer, error: customerError }] = await Promise.all([
    supabase.rpc('create_order'),
    supabase.from('customer').select('email, first_name, last_name').single(),
  ])

  if (error) {
    return new Response(JSON.stringify({ error: error.message }), {
      status: 400,
      headers: { 'Content-Type': 'application/json' },
    })
  }

  if (customerError) {
    console.error(`Failed to fetch customer for order ${orderId}: ${customerError.message}`)
  } else {
    const emailPromise = fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${Deno.env.get('RESEND_API_KEY')}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        from: Deno.env.get('EMAIL_FROM'),
        to: customer.email,
        template: {
          id: Deno.env.get('RESEND_TEMPLATE_ID'),
          variables: {
            first_name: customer.first_name,
            order_id: String(orderId),
          },
        },
      }),
    }).then(async (res) => {
      if (!res.ok) {
        console.error(`Failed to send confirmation email for order ${orderId}: ${await res.text()}`)
      }
    }).catch((err) => {
      console.error(`Failed to send confirmation email for order ${orderId}: ${err}`)
    })

    EdgeRuntime.waitUntil(emailPromise)
  }

  return new Response(JSON.stringify({ orderId }), {
    headers: { 'Content-Type': 'application/json' },
  })
})
