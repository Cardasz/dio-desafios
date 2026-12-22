import test from 'node:test'
import assert from 'node:assert/strict'
import {sandbox} from '../src/agente/consultas.mjs'
const periodo={start_date:'2026-09-24',end_date:'2026-12-22'}
const ler=async()=>({periodo,linhas:[
 {conta:'Plaid Checking',date:'2026-12-03',cat:'FOOD_AND_DRINK',valor:1000,moeda:'USD',pending:false},
 {conta:'Plaid Saving',date:'2026-12-03',cat:'FOOD_AND_DRINK',valor:1200,moeda:'USD',pending:false},
 {conta:'Plaid Checking',date:'2026-12-03',cat:'FOOD_AND_DRINK',valor:900,moeda:'USD',pending:true}
]})
test('Conta, categoria, período e pendências',async()=>{
 const r=await sandbox('Quanto gastei com alimentação na corrente de 01/12/2026 a 10/12/2026?',ler)
 assert.match(r.texto,/US\$ 10,00/)
 assert.match(r.nota,/Pendentes: 1/)
 assert.match(r.nota,/Plaid Checking/)
})
test('Intervalo vazio e data inválida',async()=>{
 assert.match((await sandbox('Extrato de 01/12/2026 a 02/12/2026',ler)).texto,/Nenhuma/)
 assert.ok(!(await sandbox('Extrato de 31/11/2026',ler)).rows)
})
test('Modelo local e cálculo isolado na interface HTTP',async()=>{
 for(const pergunta of ['Meu saldo','Últimas transações','Três padrões de gastos']){
  const r=await fetch('http://127.0.0.1:4387/chat',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({pergunta})})
  const a=await r.json()
  assert.equal(a.modelo,'Qwen2.5 local')
  assert.ok(a.dica&&a.sugestao)
  assert.doesNotMatch(a.dica,/\d/)
  if(pergunta==='Meu saldo')assert.match(a.texto,/300,00/)
 }
})
