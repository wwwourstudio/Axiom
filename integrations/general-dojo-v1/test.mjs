import assert from 'node:assert/strict'
import { GENERAL_CAPABILITIES,compileGeneralDojo,planCapabilityRemoval } from './graph.ts'
let checks=0
const scope=(requested,installed=[])=>({kind:'app',requested,installed,reviewIntent:true})
function validate(plan){
 const checked=new Set()
 for(const node of plan.nodes){
  assert(!checked.has(node.id)); assert(node.dependsOn.every(dep=>checked.has(dep)))
  checked.add(node.id)
 }
 assert(checked.has('dashboard'));assert(checked.has('owner-auth'));assert(checked.has('owner-data'))
 assert(plan.releaseReady===false);assert(plan.nodes.filter(n=>n.kind==='endpoint').every(n=>n.state==='unqualified'))
 checks++
}
validate(compileGeneralDojo(scope([])))
for(const a of GENERAL_CAPABILITIES){
 for(const b of GENERAL_CAPABILITIES){
  const req=[...new Set([a.id,b.id])]
  const plan=compileGeneralDojo(scope(req))
  validate(plan)
  assert.deepEqual(compileGeneralDojo(scope([...req].reverse())),plan)
  for(const id of plan.capabilities){
   const change=planCapabilityRemoval(scope(req),id)
   if(change.allowed)assert(!compileGeneralDojo(change.scope).capabilities.includes(id))
   else assert(compileGeneralDojo(change.scope).capabilities.includes(id))
  }
 }
}
const custom={id:'custom-observatory',label:'Observatory',dependsOn:['database'],pages:['Observation history'],records:['Observation'],endpoints:['Instrument connection'],controls:['Observation settings']}
const catalog=[...GENERAL_CAPABILITIES,custom]
validate(compileGeneralDojo(scope(['custom-observatory']),catalog))
assert(compileGeneralDojo(scope(['custom-observatory']),catalog).dashboardControls.includes('dashboard:custom-observatory:observation-settings'))
assert(!planCapabilityRemoval(scope(['custom-observatory']),'database',catalog).allowed)
for(const invalid of [
 [...catalog,{...custom}],
 [...GENERAL_CAPABILITIES,{...custom,dependsOn:['custom-observatory']}],
 [...GENERAL_CAPABILITIES,{...custom,dependsOn:['not-installed']}],
 [...GENERAL_CAPABILITIES,{...custom,controls:['Same','same']}]
])assert.throws(()=>compileGeneralDojo(scope(['custom-observatory']),invalid))
assert.throws(()=>compileGeneralDojo(scope(['unknown'])))
console.log('PASS',checks,'valid mixed/custom graph fixtures plus invalid registry, cycle, dependency removal, and endpoint qualification checks')
