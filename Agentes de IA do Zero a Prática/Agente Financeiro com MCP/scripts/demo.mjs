import {fileURLToPath} from 'node:url'
process.chdir(fileURLToPath(new URL('../',import.meta.url)))
import {readFileSync,writeFileSync} from 'node:fs'
import vm from 'node:vm'
const read=f=>readFileSync(f,'utf8')
const banco=JSON.parse(read('dados/dados.json'))
const agente=read('src/agente/agente.mjs').replace('export async function responder','async function responder')
const aplicacao=read('src/frontend/app.js')
const inicio=aplicacao.indexOf("    const r=await fetch('/chat'")
const fim=aplicacao.indexOf('  }catch',inicio)
if(inicio<0||fim<0)throw Error('Revisar app.js')
const js=agente+'\nconst banco='+JSON.stringify(banco)+'\n'+aplicacao.slice(0,inicio)+
 '    turn.a=await responder(q,async nome=>({linhas:banco[nome],data:banco.data}))\n'+aplicacao.slice(fim)
new vm.Script(js)
const html=read('src/frontend/index.html').replace('<link rel="stylesheet" href="style.css">',()=>'<style>'+read('src/frontend/style.css')+'</style>')
 .replace('<script src="app.js"></script>',()=>'<script>'+js+'</script>')
 .replace('MCP local · Somente leitura','Amostra offline · Respostas por regras')
 .replace('Não consegui consultar o servidor local. Confira se o servidor está aberto e tente novamente.','Falha ao ler a amostra. Recarregue a página.')
if(/fetch\(|PLAID_SECRET|access-sandbox-|Gabriel Morais|src="app.js"/i.test(html))throw Error('Verifique o conteúdo da demonstração')
writeFileSync('entrega/Astra-Finance.html',html)
console.log('Demonstração independente gerada.')
