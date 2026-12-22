import {createInterface} from 'node:readline'
import {readFileSync} from 'node:fs'
import {buscar} from '../integracoes/plaid.mjs'
const sandbox=process.argv.includes('--sandbox')
const banco=sandbox?null:JSON.parse(readFileSync(new URL('../../dados/dados.json',import.meta.url)))
const tools=['contas','movimentos'].map(name=>({name,description:'Consultar '+name+' fictícios. '+(sandbox&&name==='contas'?'Saldos em USD':'Valores em centavos de USD'),inputSchema:{type:'object',properties:{},additionalProperties:false}}))
async function executar({method,params}){
  switch(method){
    case 'initialize': return {protocolVersion:'2025-03-26',capabilities:{tools:{}},serverInfo:{name:sandbox?'astra-sandbox':'astra-local',version:'1.0.0'}}
    case 'ping':return {}
    case 'tools/list':return {tools}
    case 'tools/call':
      if(!tools.some(t=>t.name===params?.name)||Object.keys(params.arguments??{}).length) throw {code:-32602,message:'Ferramenta ou parâmetros inválidos'}
      return {content:[{type:'text',text:JSON.stringify(sandbox?await buscar(params.name):{data:banco.data,linhas:banco[params.name]})}]}
    default: throw {code:-32601,message:'Método desconhecido'}
  }
}
for await(const line of createInterface({input:process.stdin})){
  let id=null
  try{
    const req=JSON.parse(line)
    if(req.id===undefined)continue
    id=req.id
    console.log(JSON.stringify({jsonrpc:'2.0',id,result:await executar(req)}))
  }catch(e){ console.log(JSON.stringify({jsonrpc:'2.0',id,error:typeof e.code==='number'?e:{code:-32000,message:['PRODUCT_NOT_READY','INVALID_API_KEYS','INVALID_ACCESS_TOKEN','ITEM_LOGIN_REQUIRED','CONFIG'].includes(e.message)?e.message:'INDISPONIVEL'}})) }
}
