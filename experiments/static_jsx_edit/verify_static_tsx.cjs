const ts=require('typescript');
const fs=require('node:fs');const r=JSON.parse(fs.readFileSync(0,'utf8'));
function inspect(source){
 const sf=ts.createSourceFile('synthetic-fixture.tsx',source,ts.ScriptTarget.Latest,true,ts.ScriptKind.TSX);
 if(sf.parseDiagnostics.length!==0)throw Error('Parse diagnostics');
 if(sf.statements.length!==1||!ts.isFunctionDeclaration(sf.statements[0]))throw Error('Unexpected statements');
 const f=sf.statements[0];if(f.name?.text!=='Fixture'||f.parameters.length!==0||f.body?.statements.length!==1||!ts.isReturnStatement(f.body.statements[0]))throw Error('Unexpected wrapper');
 const forbidden=[],labels={};let elements=0;
 function visit(n){
  if(ts.isJsxExpression(n)||ts.isJsxSpreadAttribute(n)||ts.isCallExpression(n)||ts.isImportDeclaration(n)||ts.isNewExpression(n))forbidden.push(ts.SyntaxKind[n.kind]);
  if(ts.isJsxElement(n)){
    elements++;
    const target=n.openingElement.attributes.properties.find(a=>ts.isJsxAttribute(a)&&a.name.getText(sf)==='data-axiom-edit-id');
    if(target){if(!target.initializer||!ts.isStringLiteral(target.initializer)||n.children.length!==1||!ts.isJsxText(n.children[0]))throw Error('unexpected target');labels[target.initializer.text]=n.children[0].getText(sf);}
  }
  ts.forEachChild(n,visit);
 }
 visit(sf);if(forbidden.length)throw Error('Unexpected AST constructs');return {parse_diagnostics:0,top_level_statements:1,elements,labels,forbidden};
}
const before=inspect(r.request.source),after=inspect(r.accepted.candidate),restored=inspect(r.restored.candidate);
if(before.labels.status!=='Synced collections'||after.labels.status!=='Configured collections'||before.labels.heading!==after.labels.heading||JSON.stringify(before)!==JSON.stringify(restored)||before.elements!==after.elements)throw Error('independent AST mismatch');
console.log(JSON.stringify({scope:'syntax/AST parse only; no generated JSX execution',typescript_version:ts.version,before,after,restored},null,2));
