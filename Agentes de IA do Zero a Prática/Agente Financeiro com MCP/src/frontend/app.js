const $=s=>document.querySelector(s)
const input=$('textarea'),send=$('form button'),chat=$('article')
let sessions=[],current=null,busy=false
function add(parent,tag,txt,cls){
  const el=document.createElement(tag)
  if(cls)el.className=cls
  el.textContent=txt
  parent.append(el)
  return el
}
function render(){
  $('#welcome').hidden=!!current
  $('#history').replaceChildren()
  if(!sessions.length)add($('#history'),'p','Suas conversas aparecerão aqui.')
  sessions.forEach(s=>{
    const b=add($('#history'),'button',s[0].q,s===current?'selected':'')
    b.onclick=()=>select(s)
  })
  chat.replaceChildren()
  for(const {q,a} of current||[]){
    add(chat,'div',q,'user')
    const box=add(chat,'div','','answer')
    add(box,'strong','✦  Astra')
    add(box,'p',a?.texto||'Consultando os dados…')
    if(a?.rows?.length){
      const table=add(add(box,'div','','wrap'),'table','')
      if(a.cab.length>=3)table.className='detalhes'
      const tr=add(table,'tr','')
      a.cab.forEach(h=>add(tr,'th',h))
      for(const row of a.rows){
        const r=add(table,'tr','')
        row.forEach((v,i)=>{add(r,'td',v).dataset.campo=a.cab[i]})
      }
    }
    if(a?.nota){
      const el=add(box,'small',a.nota)
      if(a.nota.endsWith('https://docs.pluggy.ai/pt/docs/get-started/faq')){
        el.textContent=''
        const link=add(el,'a','Consultar a fonte na Pluggy ↗')
        link.href='https://docs.pluggy.ai/pt/docs/get-started/faq'
        link.target='_blank'
        link.rel='noopener noreferrer'
      }
    }
    if(a?.dica){
      const panel=add(box,'div','','dica')
      add(panel,'small','✦  '+a.modelo)
      add(panel,'div',a.dica)
      const b=add(panel,'button',a.sugestao+'  →','continuar')
      b.onclick=()=>ask(a.sugestao)
    }else if(a?.modelo)add(box,'small',a.modelo)
  }
  $('#scroll').scrollTop=0
  if(current)chat.children[chat.children.length-2]?.scrollIntoView({block:'start'})
}
function select(s){
  current=s
  $('#side').classList.remove('open')
  input.value=''
  input.oninput()
  render()
  input.focus()
}
input.oninput=()=>{
  send.disabled=busy||!input.value.trim()
  input.style.height='auto'
  input.style.height=input.scrollHeight+'px'
}
async function ask(q){
  if(!q||busy)return
  busy=true
  if(!current){current=[];sessions.unshift(current)}
  const turn={q}
  current.push(turn)
  input.value=''
  input.oninput()
  render()
  try{
    const r=await fetch('/chat',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({pergunta:q}),signal:AbortSignal.timeout(75000)})
    if(!r.ok&&r.status!==503)throw Error()
    turn.a=await r.json()
    if(!turn.a?.texto)throw Error()
  }catch{turn.a={texto:'Não consegui consultar o servidor local. Confira se o servidor está aberto e tente novamente.'}}
  busy=false
  input.oninput()
  render()
}
$('form').onsubmit=e=>{e.preventDefault();ask(input.value.trim())}
input.onkeydown=e=>{if(e.key==='Enter'&&!e.shiftKey&&!e.isComposing){e.preventDefault();$('form').requestSubmit()}}
document.querySelectorAll('[data-q]').forEach(b=>b.onclick=()=>ask(b.dataset.q))
$('#novo').onclick=()=>select(null)
$('#menu').onclick=()=>$('#side').classList.add('open')
$('#close').onclick=()=>$('#side').classList.remove('open')
render()

// Roteiro opcional, apenas para a janela de demonstração do Sandbox.
if(location.origin==='http://127.0.0.1:4388' && location.hash==='#testes'){
  const perguntas=[
    'Gere um relatório em Excel com os meus gastos por categoria nos últimos 90 dias.',
    'Qual é o saldo da conta corrente?',
    'Quanto gastei com alimentação?',
    'Mostre as últimas cinco transações.',
    'Quais são os três padrões de gastos?'
  ]
  let parar=false
  const status=add($('main'),'button','Parar demonstração','continuar')
  status.style.cssText='text-align:center;padding:0 0 14px'
  status.type='button'
  function cancelar(){parar=true; status.remove()}
  status.onclick=cancelar
  input.addEventListener('input',cancelar,{once:true})
  for(const b of document.querySelectorAll('#novo, #history, [data-q], article'))b.addEventListener('click',cancelar,{once:true})
  async function demonstrar(){
    for(const [i,q] of perguntas.entries()){
      if(parar)return
      status.textContent='Teste '+(i+1)+' de '+perguntas.length+' · Parar demonstração'
      await ask(q)
      if(parar)return
      await new Promise(resolve=>setTimeout(resolve,4500))
    }
    status.remove()
  }
  setTimeout(demonstrar,1600)
}
