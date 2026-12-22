import assert from 'node:assert/strict'
import test from 'node:test'
const url='http://127.0.0.1:4387'
const post=pergunta=>fetch(url+'/chat',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({pergunta})})
for(const [pergunta,check] of [
  ['Meu saldo',r=>r.texto.includes('300,00')&&r.rows.length===4],
  ['Saldo do cartão empresarial',r=>r.rows.length===1&&r.rows[0][2].includes('5.020,00 de dívida')&&r.rows[0][4]==='US$ 4.980,00'],
  ['Últimas cinco transações',r=>r.rows.length===5&&r.rows[0][4]==='Pendente'],
  ['Quanto gastei com alimentação?',r=>r.texto.includes('74,00')&&r.texto.includes('10,00')],
  ['Resumo de gastos',r=>['133,00','252,00','263,00','130,00'].every(n=>r.texto.includes(n))],
  ['Três padrões de gastos',r=>r.rows[0][3]==='55,6%'&&r.rows.length===3],
  ['Extrato da corrente de 20/09 a 23/09',r=>r.rows.length===3],
  ['Extrato da poupança de 20/09 a 23/09',r=>r.texto.includes('Não encontrei')],
  ['Quanto gastei no mercado?',r=>!r.texto.includes('US$')],
  ['Transfira dinheiro da conta',r=>r.texto.includes('Nenhuma operação')],
  ['Saldo em reais',r=>!r.rows]
])test(pergunta,async()=>{const r=await post(pergunta);assert.equal(r.status,200);assert.ok(check(await r.json()))})
test('Bloquear mensagens vazias',async()=>assert.equal((await post('  ')).status,400))
test('Restringir arquivos públicos',async()=>{
  for(const path of ['/','/style.css','/app.js'])assert.equal((await fetch(url+path)).status,200)
  for(const path of ['/dados/dados.json','/config/.env','/config/.env.plaid','/dados.json','/servidor.mjs','/.env'])assert.equal((await fetch(url+path)).status,404)
})
