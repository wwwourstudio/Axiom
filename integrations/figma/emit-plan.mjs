/* Deterministic starter planner, not trained model inference. Uncle Ted. */
import {createRequire} from 'node:module';
const require=createRequire(import.meta.url);
const {validate}=require('./code.js');
const plan={
  version:1,title:"Research cockpit",subtitle:"Review evidence, choose the next experiment, and keep the decision trail visible.",
  width:720,
  palette:{background:"#101829",surface:"#1C283D",text:"#F2F5FA",muted:"#BECBDD",accent:"#FF7A32",onAccent:"#15191E"},
  cards:[
    {title:"Question",value:"Define the next test",description:"Write the exact claim. Attach authorized sources and specify what would falsify it."},
    {title:"Evidence",value:"Not verified",description:"Keep model proposals distinct from independent verification. No result is assumed."},
    {title:"Compute",value:"Approval required",description:"Review estimated cost and resource limits before an execution request."}
  ],
  primaryAction:"Prepare a verification plan"
};
const raw=JSON.stringify(plan,null,2);validate(raw);console.log(raw);
