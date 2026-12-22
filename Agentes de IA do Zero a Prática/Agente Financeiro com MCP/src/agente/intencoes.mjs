// Classificador local de vizinho mais próximo com similaridade de cosseno.
const exemplos={
 contas:['quanto tenho','quanto posso usar','quanto posso gastar','meu poder de compra disponível','quanto tenho guardado','qual meu saldo','mostrar minhas contas','quanto devo no cartão','dinheiro disponível'],
 extrato:['ver histórico de compras','ver minhas compras recentes','quais foram as últimas compras','ver últimos lançamentos','consultar extrato','listar movimentações','mostrar últimas transações'],
 resumo:['para onde foi meu dinheiro','onde estou gastando mais','como se distribuem minhas despesas','quais são meus gastos','resumo por categoria','analisar consumo','minhas maiores despesas']
}
function vetor(s){
 const termos=s.toLowerCase().normalize('NFD').replace(/\p{M}/gu,'').match(/[a-z]+/g)??[]
 return new Set(termos.filter(t=>!['de','o','a','as','os','meu','minhas','meus','minha','por','no','na','e','do','da','que'].includes(t)))
}
const treino=Object.entries(exemplos).flatMap(([classe,frases])=>frases.map(f=>[classe,vetor(f)]))
export function classificar(texto){
 const v=vetor(texto)
 const scores=treino.map(([classe,x])=>{
   const comuns=[...x].filter(t=>v.has(t)).length
   return {classe,peso:comuns>=2?comuns/Math.sqrt(x.size*v.size):0}
 }).sort((a,b)=>b.peso-a.peso)
 const melhor=scores[0]
 const outro=scores.find(r=>r.classe!==melhor.classe)
 return melhor.peso>=0.75&&melhor.peso-outro.peso>=0.1?melhor.classe:null
}
