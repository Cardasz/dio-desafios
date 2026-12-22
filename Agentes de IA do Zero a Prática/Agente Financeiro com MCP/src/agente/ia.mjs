import {existsSync} from 'node:fs'
import {fileURLToPath} from 'node:url'
const pesos=fileURLToPath(new URL('../../.cache/astra.gguf',import.meta.url))
let motor
let fila=Promise.resolve()
async function iniciar(){
 const {getLlama,LlamaChatSession}=await import('node-llama-cpp')
 const llama=await getLlama({gpu:false,build:'never'})
 const modelo=await llama.loadModel({modelPath:pesos,gpuLayers:0})
 const contexto=await modelo.createContext({contextSize:1024,threads:3})
 return {llama,contexto,LlamaChatSession}
}
const opcoes=frases=>'('+frases.map(f=>JSON.stringify(f)).join(' | ')+')'
async function gerar(pergunta,resposta){
 const {llama,contexto,LlamaChatSession}=await (motor??=iniciar())
 const conta=resposta.cab[0]==='Conta',extrato=resposta.cab[0]==='Data'
 const ideias=conta?[
  'O limite do cartão é crédito, não dinheiro em conta.',
  'O saldo atual pode incluir valores ainda indisponíveis.',
  'Um campo sem informação não significa saldo zero.'
 ]:extrato?[
  'O sinal de menos indica saída e o de mais indica entrada.',
  'A data mais recente aparece primeiro.',
  'Uma saída também pode ser o pagamento de uma fatura.'
 ]:[
  'Uma transferência entre contas não é uma compra.',
  'Pagar a fatura não deve duplicar os gastos do cartão.',
  'Os totais consideram apenas movimentações confirmadas.'
 ]
 const perguntas=conta?['Ver as últimas cinco transações','Resumir meus gastos por categoria']:['Qual é o meu saldo?',extrato?'Quais são os três padrões de gastos?':'Ver as últimas cinco transações']
 const grammar=await llama.createGrammar({grammar:'root ::= '+opcoes(ideias)+' " | " '+opcoes(perguntas)})
 const session=new LlamaChatSession({contextSequence:contexto.getSequence(),systemPrompt:'Você é Astra. Escolha uma explicação útil para a pergunta e sugira a próxima consulta. Responda em português no formato explicação | pergunta.'})
 try{
  const saida=await session.prompt('Pergunta: '+pergunta.slice(0,160)+'\nResultado: '+resposta.texto.slice(0,250)+'\nExplicações: '+ideias.join(' ')+'\nConsultas: '+perguntas.join(' '),{grammar,maxTokens:80,temperature:0,signal:AbortSignal.timeout(18000)})
  const [dica,sugestao]=saida.trim().split(' | ')
  if(!ideias.includes(dica)||!perguntas.includes(sugestao))throw Error('Formato')
  return {...resposta,dica,sugestao,modelo:'Qwen2.5 local'}
 }finally{session.dispose({disposeSequence:true})}
}
export function enriquecer(pergunta,resposta){
 if(!resposta.rows?.length||!existsSync(pesos))return resposta
 const trabalho=fila.then(()=>gerar(pergunta,resposta))
 fila=trabalho.then(()=>{},()=>{})
 return trabalho.catch(()=>({...resposta,modelo:'Explicação por IA indisponível'}))
}
