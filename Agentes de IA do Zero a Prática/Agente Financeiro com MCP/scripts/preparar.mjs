import {fileURLToPath} from 'node:url'
process.chdir(fileURLToPath(new URL('../',import.meta.url)))
import {spawn} from 'node:child_process'
import {createInterface} from 'node:readline'
import {existsSync,writeFileSync,readFileSync,mkdirSync} from 'node:fs'
import {parseEnv} from 'node:util'
import {resolve} from 'node:path'
if(existsSync('config/.env.plaid')){console.log('Item já provisionado.');process.exit(0)}
const {PLAID_CLIENT_ID,PLAID_SECRET,PLAID_ENV}=parseEnv(readFileSync('config/.env','utf8'))
if(!PLAID_CLIENT_ID||!PLAID_SECRET||PLAID_ENV!=='sandbox')throw Error('Confira a configuração Sandbox')
const base=resolve('.cache')
mkdirSync(base,{recursive:true})
const child=spawn('uvx',['--with','plaid-python==38.0.0','--from','mcp-server-plaid==0.1.1','mcp-server-plaid'],{
 env:{...process.env,PLAID_CLIENT_ID,PLAID_SECRET,UV_CACHE_DIR:resolve(base,'uv'),UV_TOOL_DIR:resolve(base,'tools'),UV_PYTHON_INSTALL_DIR:resolve(base,'python'),TEMP:base,TMP:base,PYTHONUTF8:'1'},
 stdio:['pipe','pipe','pipe'],windowsHide:true})
const lines=createInterface({input:child.stdout})[Symbol.asyncIterator]()
let status='Inicialização'
child.stderr.on('data',data=>{
 const msg=data.toString().match(/ModuleNotFoundError|ImportError|SSLError|ConnectTimeout|CERTIFICATE_VERIFY_FAILED|ConnectionError|No solution found/)
 if(msg)console.error(msg[0])
})
const timer=setTimeout(()=>{console.error('Tempo excedido',status);child.kill();process.exit(1)},150000)
async function rpc(id,method,params){
 child.stdin.write(JSON.stringify({jsonrpc:'2.0',method,id,params})+'\n')
 if(!id)return
 for(;;){
  const line=await lines.next()
  if(line.done)throw Error()
  const obj=JSON.parse(line.value)
  if(obj.id===id)return obj.result
 }
}
try{
 await rpc(1,'initialize',{protocolVersion:'2025-03-26',capabilities:{},clientInfo:{name:'astra',version:'1'}})
 await rpc(undefined,'notifications/initialized',{})
 const {tools}=await rpc(2,'tools/list',{})
 const name='get_sandbox_access_token'
 if(!tools.some(t=>t.name===name))throw Error()
 console.log('MCP Plaid pronto. Criando Item de teste.')
 status='Criação do Item'
 const result=await rpc(3,'tools/call',{name,arguments:{initial_products:'transactions'}})
 const text=result.content.map(t=>t.text).join('\n')
 const token=text.match(/Access Token:\s*(access-sandbox-[\w-]+)/)?.[1]
 if(!token||result.isError){
   console.error(text.match(/INVALID_API_KEYS|INVALID_CLIENT_ID|INVALID_SECRET|CERTIFICATE_VERIFY_FAILED|SSLError|HTTPSConnectionPool|Timeout|INVALID_REQUEST|INVALID_INPUT|INVALID_FIELD|ConnectionError/)?.[0]??'Resposta sem token')
   throw Error()
 }
 status='Persistência'
 writeFileSync('config/.env.plaid','PLAID_ACCESS_TOKEN='+token+'\n',{flag:'wx',mode:0o600})
 console.log('Item Sandbox armazenado em arquivo ignorado pelo Git.')
}catch{console.error('Falha em',status);process.exitCode=1}
finally{clearTimeout(timer);child.stdin.end()}
