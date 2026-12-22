const normal=s=>s.normalize('NFD').replace(/\p{M}/gu,'').toLowerCase()
const usd=n=>n==null?'Não informado':'US$ '+(n/100).toLocaleString('pt-BR',{minimumFractionDigits:2,maximumFractionDigits:2})
const soma=rows=>rows.reduce((s,r)=>s+r[3],0)
const ajuda={texto:'Consigo consultar contas, limites, saldos e movimentações desta amostra de setembro de 2026. Experimente “Quanto gastei com transporte?” ou “Ver transações de 20/09 a 25/09”.'}
export async function responder(pergunta,ler){
  const q=normal(pergunta)
  if(/\bitem\b/.test(q)&&/pluggy|o que/.test(q))return {texto:'Um Item representa a conexão entre um usuário e uma instituição financeira. Pode reunir várias contas, cada uma com suas movimentações.',nota:'Fonte · https://docs.pluggy.ai/pt/docs/get-started/faq'}
  if(/\b(pague|pagar|transfira|transferir|pix|contrate|comprar|envie|sacar|aplique|bloqueie)\b/.test(q))
    return {texto:'Este chat só faz consultas. Nenhuma operação foi realizada.'}
  if(/(ontem|hoje|semana|mes passado|janeiro|fevereiro|marco|abril|maio|junho|julho|agosto|outubro|novembro|dezembro|reais|brl|euro|previsao|projecao|amanha|investimento|bitcoin|emprestimo|juros|ano passado)/.test(q))return ajuda
  const filtro=/empresarial|business/.test(q)?3:/cartao|credito/.test(q)?2:/corrente|checking/.test(q)?0:/poupanca|saving/.test(q)?1:null
  const categoria=['Alimentação','Transporte','Lazer','Transferências','Dívidas','Receitas'].find(c=>q.includes(normal(c))) ||
    (/comida/.test(q)?'Alimentação':null)
  if(/mercado|restaurante|padaria|taxi|cinema|livraria|cafe|metro|salario/.test(q))return ajuda
  const mov=/gast|despes|resum|moviment|transac|extrato|saida|entrada|pendente|padroes|consumo|analise/.test(q)
  if(!mov && /saldo|conta|limite|disponivel|divida|cartao|dinheiro/.test(q)){
    const {linhas}=await ler('contas')
    const contas=linhas.map(([nome,atual,livre,limite],i)=>[nome,i<2?'Depósito':'Crédito',usd(atual)+(i>=2?' de dívida':''),usd(livre),usd(limite)]).filter((_,i)=>filtro===null||i===filtro)
    const total=linhas.slice(0,2).reduce((s,c)=>s+c[2],0)
    return {texto:filtro===null?'Você tem '+usd(total)+' disponíveis na corrente e na poupança. O saldo do cartão é o que você deve ao emissor. O limite é crédito para compras.':filtro>=2?'O saldo do cartão representa uma dívida. O limite indica o crédito ainda disponível.':'O disponível é a parcela do saldo que pode ser usada agora.',cab:['Conta','Tipo','Saldo atual','Disponível','Limite livre'],rows:contas,nota:'Posição em 25/09/2026 · USD · '+contas.length+' conta(s)'}
  }
  if(!mov&&!categoria)return ajuda
  if(/(?:com|em|de) (?:supermercado|saude|farmacia|viagem|roupa|aluguel|educacao|combustivel)|\bgast\w* (?:com|em) (?!setembro|[0-9])/.test(q)&&!categoria)return ajuda
  let inicio=14,fim=25
  const dias=[...q.matchAll(/\b(\d{1,2})\/(\d{1,2})(?:\/(\d{4}))?\b/g)]
  if(dias.length){
    if(dias.length>2||dias.some(d=>+d[2]!==9||d[3]&&d[3]!=='2026'))return ajuda
    inicio=+dias[0][1];fim=+dias.at(-1)[1]
  }else if(/ultimos? \d+ dias?/.test(q))inicio=26-Number(q.match(/\d+/)[0])
  else if(/\d{4}|\bdia \d|entre \d|de \d+ a \d+/.test(q)&&!q.includes('setembro de 2026'))return ajuda
  if(inicio<14||fim>25||inicio>fim)return {texto:'Escolha um intervalo entre 14/09 e 25/09 de 2026, período coberto pela amostra.'}
  const {linhas}=await ler('movimentos')
  const itens=linhas.filter(([dia,,cat,n,id])=>dia>=inicio&&dia<=fim&&(filtro===null||id===filtro)&&(!categoria||cat===categoria)&&(!q.includes('entrada')||n<0)&&(!q.includes('saida')||n>0))
  const ok=itens.filter(r=>!r[5]),pend=itens.filter(r=>r[5])
  const nota=inicio+'/09 a '+fim+'/09/2026 · Confirmadas: '+ok.length+' · Pendentes: '+pend.length
  const vazio={texto:'Não encontrei movimentações para esse filtro.',nota}
  if(!itens.length)return vazio
  if(/extrato|transac|pendente|ultimas|listar|mostrar moviment/.test(q)&&!q.includes('resum')){
    const quantidade=q.match(/ultimas (\d+)/)
    if(quantidade&&Number(quantidade[1])!==5)return ajuda
    const lista=(q.includes('pendente')?pend:itens).slice(0,/ultimas|recentes/.test(q)?5:itens.length)
    if(!lista.length)return vazio
    const {linhas:contas}=await ler('contas')
    return {texto:'Movimentações da mais recente à mais antiga.',cab:['Data','Descrição','Conta','Valor','Estado'],rows:lista.map(([d,n,,v,id,p])=>[d+'/09',n,contas[id][0],(v>0?'−':'+')+usd(Math.abs(v)),p?'Pendente':'Confirmada']),nota}
  }
  const saidas=ok.filter(r=>r[3]>0)
  const consumo=saidas.filter(r=>!['Transferências','Dívidas'].includes(r[2]))
  const grupos=[...new Set(consumo.map(r=>r[2]))].map(c=>[c,soma(consumo.filter(r=>r[2]===c))]).sort((a,b)=>b[1]-a[1])
  if(q.includes('padroes')&&grupos.length){
    return {texto:'As maiores categorias de consumo confirmado somam '+usd(soma(consumo))+'.',cab:['Categoria','Compras','Total','% do consumo'],rows:grupos.map(([c,v])=>[c,consumo.filter(r=>r[2]===c).length,usd(v),(100*v/soma(consumo)).toFixed(1).replace('.',',')+'%']),nota}
  }
  const texto=categoria?categoria+' · '+usd(Math.abs(soma(ok)))+' em movimentações confirmadas.':
    'Consumo de '+usd(soma(consumo))+'. Entradas de '+usd(Math.abs(soma(ok.filter(r=>r[3]<0))))+' e saídas de '+usd(soma(saidas))+'. As saídas incluem '+usd(soma(saidas)-soma(consumo))+' em transferências e dívidas.'
  return {texto:texto+(pend.length?' Pendente fora dos totais: '+usd(soma(pend))+'.':''),cab:['Consumo por categoria','Valor'],rows:categoria?[]:grupos.map(([c,v])=>[c,usd(v)]),nota}
}
