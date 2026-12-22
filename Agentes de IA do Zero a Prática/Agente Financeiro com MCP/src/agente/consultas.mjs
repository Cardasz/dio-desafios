import {classificar} from './intencoes.mjs'
const normal=s=>s.toLowerCase().normalize('NFD').replace(/\p{M}/gu,'')
const moeda=v=>v==null?'Não informado':'US$ '+v.toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2})
const data=d=>d.split('-').reverse().join('/')
const soma=rows=>rows.reduce((s,t)=>s+t.valor,0)
const categorias={FOOD_AND_DRINK:'Alimentação',TRANSPORTATION:'Transporte',TRAVEL:'Viagens',RENT_AND_UTILITIES:'Aluguel e contas',GENERAL_MERCHANDISE:'Mercadorias',PERSONAL_CARE:'Cuidados pessoais',ENTERTAINMENT:'Lazer',MEDICAL:'Saúde',TRANSFER_OUT:'Transferências',LOAN_PAYMENTS:'Dívidas',GENERAL_SERVICES:'Serviços',HOME_IMPROVEMENT:'Casa',BANK_FEES:'Tarifas'}
const nome=c=>categorias[c]??c.replaceAll('_',' ')
const ajuda={texto:'Consulte saldo, contas, últimas transações ou gastos por categoria nos últimos 90 dias. Para filtrar, use datas como DD/MM/AAAA dentro desse intervalo.'}
export async function sandbox(pergunta,ler){
 const q=normal(pergunta)
 if(/\b(pagar|pague|pix|transfira|transferir|comprar|invista|envie|saque|contratar|contrate|bloquear)\b/.test(q))return {texto:'Apenas consultas são permitidas. Nenhuma operação foi realizada.'}
 if(/reais|brl|euro|ontem|hoje|semana|mes|amanha|janeiro|fevereiro|marco|abril|maio|junho|julho|agosto|setembro|outubro|novembro|dezembro/.test(q))return ajuda
 if(/\bitem\b/.test(q)&&/pluggy|o que/.test(q))return {texto:'Na Pluggy, um Item representa a conexão de um usuário com uma instituição financeira. A conexão pode reunir várias contas. Cada transação registra uma movimentação em uma dessas contas.',nota:'Pluggy Docs MCP · https://docs.pluggy.ai/pt/docs/get-started/faq'}
 const classe=classificar(q)
 const mov=classe==='extrato'||classe==='resumo'||/gast|consumo|despes|resum|padro|extrato|transa[cç]|moviment|pendente|categor|saida|entrada/.test(q)
 if(!mov&&classe!=='contas'&&!/saldo|dinheiro|contas?|disponivel|cartao|limite|divida/.test(q))return ajuda
 if(/ultimos? \d+ dias/.test(q)&&!q.includes('90 dias'))return ajuda
 const {linhas:base,periodo}=await ler(mov?'movimentos':'contas')
 const filtro=/empresarial|business/.test(q)?'business credit card':/cartao|credito/.test(q)?'credit card':/corrente|checking/.test(q)?'checking':/poupanca|saving/.test(q)?'saving':/money market/.test(q)?'money market':null
 const linhas=filtro?base.filter(t=>normal(mov?t.conta:t.name).includes(filtro)):base
 if(!linhas.length)return {texto:'Não encontrei registros para essa conta no período consultado.'}
 if(linhas.some(t=>t.moeda!=='USD'))return {texto:'Encontrei moeda diferente de USD ou sem identificação. O cálculo foi interrompido.'}
 if(!mov){
  const depositos=linhas.filter(c=>c.type==='depository')
  const disponivel=depositos.filter(c=>c.available!=null)
  const total=disponivel.reduce((s,c)=>s+Math.round(100*c.available),0)/100
  const tipo={depository:'Depósito',credit:'Cartão',loan:'Empréstimo',investment:'Investimento',brokerage:'Corretora'}
  const relatorio={texto:'Disponível nas contas de depósito com valor informado ('+disponivel.length+' de '+depositos.length+'): '+(disponivel.length?moeda(total):'Não informado')+'. O saldo positivo de um cartão é o valor devido ao emissor. Crédito livre e investimentos ficam fora da soma.',cab:['Conta','Tipo','Saldo atual','Dinheiro disponível','Crédito livre'],rows:linhas.map(c=>[c.name,tipo[c.type]??c.type,moeda(c.current)+(['credit','loan'].includes(c.type)&&c.current>0?' de dívida':''),c.type==='depository'?moeda(c.available):'—',c.type==='credit'?moeda(c.available):'—']),nota:'Plaid Sandbox · '+linhas.length+' contas · Consulta em '+data(periodo.end_date)+' · Saldos reportados pela API'}
  if(filtro&&linhas.every(c=>c.type==='credit'))relatorio.texto='O saldo positivo é a dívida com o emissor do cartão. O crédito livre é o limite disponível para compras.'
  return relatorio
 }
 const datas=[...q.matchAll(/(\d\d)\/(\d\d)\/(\d{4})/g)].map(m=>m[3]+'-'+m[2]+'-'+m[1])
 if(datas.length>2||datas.some(d=>!Number.isFinite(Date.parse(d))||new Date(d).toISOString().slice(0,10)!==d)||q.split('/').length!==1+2*datas.length)return ajuda
 const ini=datas[0]??periodo.start_date,fim=datas.at(-1)??periodo.end_date
 if(ini<periodo.start_date||fim>periodo.end_date||fim<ini)return {texto:'Use datas de '+data(periodo.start_date)+' a '+data(periodo.end_date)+'.'}
 const cat=Object.keys(categorias).find(c=>q.includes(normal(categorias[c])))??(/comida|alimentacao/.test(q)?'FOOD_AND_DRINK':null)
 if(/supermercado|uber|restaurante|mercado|farmacia/.test(q)||!cat&&!filtro&&/gastei (com|no|na)|gastos com/.test(q))return ajuda
 if(/\b(em|com|no|na) (?!\d|alimentacao|transporte|lazer|viagens|saude|cuidados pessoais|mercadorias|aluguel|transferencias|dividas|comida)/.test(q)&&!cat&&!filtro)return ajuda
 const todos=linhas.filter(t=>t.date>=ini&&t.date<=fim&&(!cat||t.cat===cat)&&(!q.includes('entrada')||t.valor<0)&&(!q.includes('saida')||t.valor>0))
 const ok=todos.filter(t=>!t.pending),pend=todos.filter(t=>t.pending)
 const nota='Plaid Sandbox · '+(filtro?[...new Set(linhas.map(t=>t.conta))].join(', ')+' · ':'')+data(ini)+' a '+data(fim)+' · Confirmadas: '+ok.length+' · Pendentes: '+pend.length
 if(!todos.length||q.includes('pendente')&&!pend.length)return {texto:'Nenhuma movimentação encontrada para esse filtro.',nota}
 if((classe==='extrato'||/extrato|transac|pendente|ultimas|recentes/.test(q))&&!/resum|padro/.test(q)){
  const n=Number(q.match(/ultimas (\d+)/)?.[1]??(/ultimas|recentes/.test(q)?5:todos.length))
  if(!n)return ajuda
  const lista=(q.includes('pendente')?pend:todos).slice(0,n)
  return {texto:'Exibindo '+lista.length+' movimentações em ordem decrescente de data.',cab:['Data','Descrição','Conta','Categoria','Valor','Estado'],rows:lista.map(t=>[data(t.date),t.name,t.conta,nome(t.cat),(t.valor>0?'−':'+')+moeda(Math.abs(t.valor)/100),t.pending?'Pendente':'Confirmada']),nota}
 }
 const saidas=ok.filter(t=>t.valor>0)
 const consumo=saidas.filter(t=>categorias[t.cat]&&!['TRANSFER_OUT','LOAN_PAYMENTS','BANK_FEES'].includes(t.cat))
 const grupos=[...new Set(consumo.map(t=>t.cat))].map(c=>{const rows=consumo.filter(t=>t.cat===c);return [nome(c),rows.length,soma(rows)]}).sort((a,b)=>b[2]-a[2])
 const valor=soma(consumo)
 const texto=cat?nome(cat)+' · Saídas confirmadas de '+moeda(soma(saidas)/100)+'.':
 'Consumo identificado de '+moeda(valor/100)+'. Entradas de '+moeda(-soma(ok.filter(t=>t.valor<0))/100||0)+' e saídas de '+moeda(soma(saidas)/100)+'. Transferências, dívidas, tarifas e demais saídas fora do consumo somaram '+moeda((soma(saidas)-valor)/100)+'.'
 const destaques=q.includes('padro')?grupos.slice(0,3).map(([c,n,v])=>c+' ('+n+' registros) representou '+(100*v/valor).toFixed(1).replace('.',',')+'% do consumo.').join(' '):''
 return {texto:texto+' '+destaques,cab:['Consumo','Compras','Valor'],rows:grupos.map(([c,n,v])=>[c,n,moeda(v/100)]),nota:nota+' · Pendentes excluídas dos totais'}
}
