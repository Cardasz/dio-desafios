import assert from 'node:assert/strict'
import test from 'node:test'
import {api,periodo} from '../src/integracoes/plaid.mjs'
const url='http://127.0.0.1:4388'
async function perguntar(pergunta){
 const r=await fetch(url+'/chat',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({pergunta})})
 assert.equal(r.status,200)
 const text=await r.text()
 assert.ok(!/access-sandbox-|PLAID_SECRET|client_id|account_id|item_id/i.test(text))
 return JSON.parse(text)
}
const usd=n=>'US$ '+(n/100).toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2})
test('Página e proteção dos arquivos',async()=>{
 assert.match(await (await fetch(url)).text(),/Plaid Sandbox/)
 for(const path of ['/config/.env','/config/.env.plaid','/src/integracoes/plaid.mjs','/.env','/.env.plaid','/plaid.mjs','/dados.json','/.cache/'])assert.equal((await fetch(url+path)).status,404)
 assert.equal((await fetch(url,{headers:{origin:'https://example.com'}})).status,403)
})
test('Contas e saldo disponível contra a API',async()=>{
 const {accounts}=await api('accounts/get')
 const r=await perguntar('Quanto tenho?')
 assert.equal(r.rows.length,accounts.length)
 const soma=accounts.filter(c=>c.type==='depository').reduce((s,c)=>s+Math.round((c.balances.available??0)*100),0)
 assert.ok(r.texto.includes(usd(soma)))
 assert.ok(r.rows.some(row=>row[1]==='Cartão'&&row[2].includes('dívida')))
})
test('Extrato e agregados contra a API com paginação independente',async()=>{
 const rows=[]
 let total
 do{
   const res=await api('transactions/get',{...periodo(),options:{count:25,offset:rows.length}})
   total=res.total_transactions
   assert.ok(res.transactions.length||!total)
   rows.push(...res.transactions)
 }while(rows.length<total)
 assert.equal(new Set(rows.map(t=>t.transaction_id)).size,total)
 const extrato=await perguntar('Últimas cinco transações')
 assert.deepEqual(extrato.rows.map(r=>r[1]),rows.slice(0,5).map(t=>t.name))
 const r=await perguntar('Três padrões de gastos')
 const ok=rows.filter(t=>!t.pending)
 for(const lista of [ok.filter(t=>t.amount>0),ok.filter(t=>t.amount<0)]){
   const valor=lista.reduce((s,t)=>s+Math.round(Math.abs(t.amount)*100),0)
   assert.ok(r.texto.includes(usd(valor)))
 }
 const comida=await perguntar('Quanto gastei com alimentação?')
 const valor=ok.filter(t=>t.personal_finance_category?.primary==='FOOD_AND_DRINK'&&t.amount>0).reduce((s,t)=>s+Math.round(t.amount*100),0)
 assert.ok(comida.texto.includes(usd(valor)))
 console.log(r.nota,r.texto)
})
test('Documentação, bloqueio de escrita e limites',async()=>{
 assert.match((await perguntar('O que é um Item na Pluggy?')).nota,/docs.pluggy.ai/)
 assert.match((await perguntar('Transfira meu saldo')).texto,/Nenhuma operação/)
 assert.ok(!(await perguntar('Qual o saldo em reais?')).rows)
 assert.ok(!(await perguntar('Gastos de 01/01/2019 a 02/01/2019')).rows)
})
