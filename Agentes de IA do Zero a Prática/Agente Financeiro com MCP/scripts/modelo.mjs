import {fileURLToPath} from 'node:url'
process.chdir(fileURLToPath(new URL('../',import.meta.url)))
import {createHash} from 'node:crypto'
import {createReadStream} from 'node:fs'
import {mkdir,rename,stat,open} from 'node:fs/promises'

const arquivo='.cache/astra.gguf'
const hash='74a4da8c9fdbcd15bd1f6d01d621410d31c6fc00986f5eb687824e7b93d7a9db'
async function valido(path){
 const h=createHash('sha256')
 for await(const chunk of createReadStream(path))h.update(chunk)
 return h.digest('hex')===hash
}
await mkdir('.cache',{recursive:true})
if(!await valido(arquivo).catch(()=>false)){
 const url='https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/9217f5db79a29953eb74d5343926648285ec7e67/qwen2.5-0.5b-instruct-q4_k_m.gguf'
 const parcial=arquivo+'.part'
 const existente=(await stat(parcial).catch(()=>({size:0}))).size
 const tamanho=491400032
 const f=await open(parcial,existente?'r+':'w')
 await f.truncate(0)
 const bloco=8*1024*1024
 let cursor=0
 async function baixar(){
   while(cursor<tamanho){
     const pos=cursor
     cursor+=bloco
     const fim=Math.min(pos+bloco,tamanho)-1
     const r=await fetch(url,{headers:{Range:'bytes='+pos+'-'+fim},signal:AbortSignal.timeout(120000)})
     if(r.status!==206||r.headers.get('content-range')!=='bytes '+pos+'-'+fim+'/'+tamanho)throw Error('Resposta parcial inválida')
     const bytes=new Uint8Array(await r.arrayBuffer())
     if(bytes.length!==fim-pos+1)throw Error('Bloco incompleto')
     await f.write(bytes,0,bytes.length,pos)
   }
 }
 try{await Promise.all(Array.from({length:5},baixar))}finally{await f.close()}
 if(!await valido(arquivo+'.part'))throw Error('Download incompleto ou inválido')
 await rename(arquivo+'.part',arquivo)
}
console.log('Qwen2.5 0.5B Instruct validado por SHA-256')
