import {readFileSync} from 'node:fs'
import {parseEnv} from 'node:util'
import {setTimeout as esperar} from 'node:timers/promises'
const ler=path=>parseEnv(readFileSync(new URL('../../config/'+path,import.meta.url),'utf8'))
export async function api(endpoint,campos={}){
 const {PLAID_ENV,PLAID_CLIENT_ID,PLAID_SECRET}=ler('.env')
 const {PLAID_ACCESS_TOKEN}=ler('.env.plaid')
 if(PLAID_ENV!=='sandbox'||!PLAID_CLIENT_ID||!PLAID_SECRET||!PLAID_ACCESS_TOKEN?.startsWith('access-sandbox-')||!['accounts/get','transactions/get'].includes(endpoint))throw Error('CONFIG')
 for(let i=0;i<4;i++){
  const r=await fetch('https://sandbox.plaid.com/'+endpoint,{method:'POST',redirect:'error',signal:AbortSignal.timeout(20000),headers:{'Content-Type':'application/json'},body:JSON.stringify({...campos,client_id:PLAID_CLIENT_ID,secret:PLAID_SECRET,access_token:PLAID_ACCESS_TOKEN})})
  const data=await r.json()
  if(r.ok)return data
  const erro=data.error_code
  if(erro==='PRODUCT_NOT_READY'&&i<3){await esperar(1500);continue}
  throw Error(['PRODUCT_NOT_READY','INVALID_API_KEYS','INVALID_ACCESS_TOKEN','ITEM_LOGIN_REQUIRED','INVALID_FIELD','INVALID_REQUEST'].includes(erro)?erro:'PLAID_HTTP_'+r.status)
 }
}
export function periodo(){
 const fim=new Date().toLocaleDateString('sv-SE',{timeZone:'America/Sao_Paulo'})
 return {start_date:new Date(Date.parse(fim)-89*86400000).toISOString().slice(0,10),end_date:fim}
}
export async function buscar(name){
 const periodoConsulta=periodo()
 if(name==='contas'){
  const {accounts}=await api('accounts/get')
  return {periodo:periodoConsulta,linhas:accounts.map(({name,type,balances:b})=>({name,type,current:b.current,available:b.available,limit:b.limit,moeda:b.iso_currency_code}))}
 }
 if(name!=='movimentos')throw Error('TOOL')
 const linhas=[]
 let total
 do{
  const res=await api('transactions/get',{...periodoConsulta,options:{offset:linhas.length,count:100}})
  total=res.total_transactions
  if(!Number.isInteger(total)||(!res.transactions.length&&linhas.length<total)||total>10000)throw Error('PAGINACAO')
  const contas=new Map(res.accounts.map(c=>[c.account_id,c.name]))
  for(const t of res.transactions)linhas.push({conta:contas.get(t.account_id)??'Não informado',date:t.date,name:t.name,valor:Math.round(t.amount*100),pending:t.pending,moeda:t.iso_currency_code,cat:t.personal_finance_category?.primary??'UNKNOWN'})
 }while(linhas.length<total)
 if(linhas.length!==total)throw Error('PAGINACAO')
 return {periodo:periodoConsulta,linhas:linhas.sort((a,b)=>b.date.localeCompare(a.date))}
}
