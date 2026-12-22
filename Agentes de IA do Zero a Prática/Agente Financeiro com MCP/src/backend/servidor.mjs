import {enriquecer} from '../agente/ia.mjs'
import http from 'node:http'
import {spawn} from 'node:child_process'
import {createInterface} from 'node:readline'
import {readFile} from 'node:fs/promises'
import {responder} from '../agente/agente.mjs'

import {sandbox} from '../agente/consultas.mjs'
const ativo=process.argv.includes('--sandbox')
const porta=ativo?4388:4387
const child=spawn(process.execPath,ativo?['mcp.mjs','--sandbox']:['mcp.mjs'],{cwd:new URL('.',import.meta.url),stdio:['pipe','pipe','inherit'],windowsHide:true})
let seq=0
const pending=new Map()
createInterface({input:child.stdout}).on('line',line=>{
  const {id,result,error}=JSON.parse(line)
  pending.get(id)?.(result,error)
})
child.on('exit',()=>process.exit(1))
function rpc(method,params){
  const id=++seq
  return new Promise((resolve,reject)=>{
    const timer=setTimeout(()=>{pending.delete(id);reject(Error('Tempo excedido'))},45000)
    pending.set(id,(result,error)=>{
      clearTimeout(timer)
      pending.delete(id)
      if(error)reject(Error(error.message))
      else resolve(result)
    })
    child.stdin.write(JSON.stringify({jsonrpc:'2.0',method,params,id})+'\n')
  })
}
await rpc('initialize',{protocolVersion:'2025-03-26',capabilities:{},clientInfo:{name:'astra-chat',version:'1.0.0'}})
child.stdin.write(JSON.stringify({jsonrpc:'2.0',method:'notifications/initialized'})+'\n')
const {tools}=await rpc('tools/list')
async function consultar(name){
  if(!tools.some(t=>t.name===name))throw Error('Ferramenta indisponível')
  const {content}=await rpc('tools/call',{name,arguments:{}})
  return JSON.parse(content[0].text)
}
const files=new Map([['/',['index.html','text/html']],['/app.js',['app.js','text/javascript']],['/style.css',['style.css','text/css']]])
const origin='http://127.0.0.1:'+porta
http.createServer(async(req,res)=>{
  res.setHeader('Cache-Control','no-store')
  res.setHeader('Content-Security-Policy',"default-src 'self'; frame-ancestors 'none'; base-uri 'none'")
  try{
    if(req.headers.host!=='127.0.0.1:'+porta||(req.headers.origin&&req.headers.origin!==origin))return res.writeHead(403).end()
    if(req.method==='GET'&&files.has(req.url)){
      const [file,type]=files.get(req.url)
      let data=await readFile(new URL('../frontend/'+file,import.meta.url))
      if(ativo&&req.url==='/')data=data.toString().replace('Demonstração local','Plaid Sandbox').replace('Dados fictícios de 25/09/2026 · MCP local · Somente leitura','Dados fictícios · Plaid via MCP · Somente leitura · Últimos 90 dias')
      return res.writeHead(200,{'Content-Type':type+';charset=utf-8'}).end(data)
    }
    if(req.method==='POST'&&req.url==='/chat'&&req.headers['content-type']==='application/json'){
      let raw=''
      req.setEncoding('utf8')
      for await(const part of req){raw+=part;if(raw.length>2048)return res.writeHead(413).end()}
      const q=JSON.parse(raw).pergunta
      if(typeof q!=='string'||!q.trim()||q.length>400)return res.writeHead(400).end()
      const result=await (ativo?sandbox:responder)(q,consultar)
      return res.writeHead(200,{'Content-Type':'application/json'}).end(JSON.stringify(await enriquecer(q,result)))
    }
    res.writeHead(404).end()
   }catch(e){
    if(ativo&&!(e instanceof SyntaxError)){
      const texto=e.message==='PRODUCT_NOT_READY'?'A Plaid ainda prepara os dados. Tente novamente em instantes.':['INVALID_API_KEYS','INVALID_ACCESS_TOKEN','ITEM_LOGIN_REQUIRED','CONFIG'].includes(e.message)?'Confira a autenticação do Sandbox no servidor.':'A consulta ao Sandbox falhou. Tente novamente em instantes.'
      return res.writeHead(503,{'Content-Type':'application/json'}).end(JSON.stringify({texto}))
    }
    res.writeHead(e instanceof SyntaxError?400:503).end()}
}).listen(porta,'127.0.0.1',()=>console.log('Astra Finance disponível em '+origin+' • Ctrl+C para encerrar'))
