// Author: Uncle Ted. Exact targeted transformation, no CSS/HTML/copy change.
function applySearchFix(html){
 const old='$("search").oninput=()=>{const q=$("search").value.trim().toLowerCase();let n=0;for(const card of document.querySelectorAll(".record")){card.hidden=!(card.dataset.key+" "+card.textContent).toLowerCase().includes(q);if(!card.hidden)n++}$("search-result").textContent=n+" records"};';
 const detail='Fictional evidence: 12/12 sample checks. This is not a native proof or execution.';
 const replacement='const detailText='+JSON.stringify(detail)+';const recordIndex=[...document.querySelectorAll(".record")].map(card=>{const texts=[card.textContent];if(card.contains($("details"))){const expanded=card.cloneNode(true);expanded.querySelector("#details").textContent="Hide details";expanded.querySelector("#evidence-status").textContent=detailText;texts.push(expanded.textContent)}return {card,terms:texts.map(text=>(card.dataset.key+" "+text).toLowerCase())}});$("search").oninput=()=>{const q=$("search").value.trim().toLowerCase();let n=0;for(const {card,terms} of recordIndex){card.hidden=!terms.some(text=>text.includes(q));if(!card.hidden)n++}$("search-result").textContent=n+" records"};';
 const oldStatus='$("evidence-status").textContent=open?"":"'+detail+'"';
 const newStatus='$("evidence-status").textContent=open?"":detailText';
 const s=html.match(/<script>(.*?)<\/script>/s);
 if(!s||s[1].split(old).length!==2||s[1].split(oldStatus).length!==2)throw Error('unexpected original script');
 const out=s[1].replace(old,replacement).replace(oldStatus,newStatus);
 return html.slice(0,s.index)+'<script>'+out+'</script>'+html.slice(s.index+s[0].length);
}
module.exports={applySearchFix};
if(require.main===module){const fs=require('fs');fs.writeFileSync('champion.html',applySearchFix(fs.readFileSync('g14-pinned-exact.html','utf8')))}
