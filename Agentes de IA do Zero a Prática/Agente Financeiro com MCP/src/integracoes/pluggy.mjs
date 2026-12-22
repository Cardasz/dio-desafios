let id=0
const headers={'Content-Type':'application/json',Accept:'application/json, text/event-stream'}
async function rpc(method,params){
 const r=await fetch('https://mcp.pluggy.ai/mcp',{method:'POST',headers,redirect:'error',signal:AbortSignal.timeout(40000),body:JSON.stringify({jsonrpc:'2.0',id:method.startsWith('notifications/')?undefined:++id,method,params})})
 if(!r.ok)throw Error('Pluggy HTTP '+r.status)
 if(r.headers.has('mcp-session-id'))headers['mcp-session-id']=r.headers.get('mcp-session-id')
 const text=await r.text()
 if(!text.trim())return
 const reply=JSON.parse(text.match(/^data: (.+)$/m)?.[1]??text)
 if(reply.error)throw Error('MCP '+reply.error.code)
 return reply.result
}
await rpc('initialize',{protocolVersion:'2025-03-26',capabilities:{},clientInfo:{name:'astra',version:'1'}})
await rpc('notifications/initialized',{})
const {tools}=await rpc('tools/list',{})
console.log('Pluggy MCP conectado. Ferramentas disponíveis:',tools.length)
if(tools.some(t=>t.name==='search_docs')){
 const data=await rpc('tools/call',{name:'search_docs',arguments:{query:'Item connection institution accounts'}})
 const faq=JSON.parse(data.content[0].text).results.find(r=>r.section==='O que é um item?')
 if(!faq)throw Error('FAQ não encontrada')
 console.log(faq.excerpt,'https://docs.pluggy.ai'+faq.url)
}
