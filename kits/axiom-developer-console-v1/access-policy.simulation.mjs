// Offline truth-table model only. Not deployed authorization, WebAuthn, Firebase,
// a credential verifier, network service, or license enforcement mechanism.
// Do not import this into a serving path. Flags are synthetic trusted fixtures,
// never browser supplied, and no real account, key or device appears in this file.
export const POLICY_VERSION = 'axiom.console.policy-simulation.v1';
export const ACTIONS = Object.freeze([
 'metadata-read','site-register','key-issue','key-revoke','device-pair','device-revoke',
 'license-review','license-change','matrix-admin','recovery-review','offline-local-read',
 'site-key-status','site-key-help','site-key-receipt'
]);
export const IDENTITIES=Object.freeze(['anonymous','unverified-owner','verified-owner','verified-matrix','verified-other','site-key']);
const sensitive=new Set(['site-register','key-issue','key-revoke','device-pair','device-revoke','license-change']);
const keyActions=new Set(['site-key-status','site-key-help','site-key-receipt']);
const fields=['identity','sameOwner','sameSite','sessionCurrent','registryCurrent','strongDevice','recentReauth','matrixUidMatch','matrixClaim','recoveryReviewed','keyActive','keyNotExpired','keyVersionCurrent','keyScopeMatch','licenseCurrent','offline','offlineLeaseCurrent','localCacheVerified'];
const booleans=fields.slice(1);
const deny=reason=>Object.freeze({decision:'deny',reason,simulation:true,execution:'none'});
const allow=reason=>Object.freeze({decision:'eligible',reason,simulation:true,execution:'none'});
export function simulateAccess(action, f) {
 if(!ACTIONS.includes(action)||!f||typeof f!=='object'||Array.isArray(f)||Object.keys(f).length!==fields.length||!fields.every(k=>Object.hasOwn(f,k))||!IDENTITIES.includes(f.identity)||!booleans.every(k=>typeof f[k]==='boolean'))return deny('malformed');
 // Offline mode cannot evaluate live revocation. Only already-authorized local
 // non-sensitive read within a bounded verified cache lease is eligible.
 if(f.offline){
   return action==='offline-local-read' && f.identity==='verified-owner' && f.sameOwner && f.sameSite && f.sessionCurrent && f.offlineLeaseCurrent && f.localCacheVerified && f.licenseCurrent
     ?allow('local-cache-only'):deny('offline-no-authority');
 }
 if(action==='offline-local-read')return deny('local-only-action');
 if(!f.registryCurrent)return deny('registry-uncertain');
 if(keyActions.has(action)){
   return f.identity==='site-key' && f.sameOwner && f.sameSite && f.keyActive && f.keyNotExpired && f.keyVersionCurrent && f.keyScopeMatch && f.licenseCurrent
     ?allow('site-scope-only'):deny('key-denied');
 }
 if(f.identity!=='verified-owner' && f.identity!=='verified-matrix')return deny('verified-owner-required');
 if(!f.sameOwner||!f.sessionCurrent)return deny('owner-session-mismatch');
 if(action==='matrix-admin'){
   return f.identity==='verified-matrix'&&f.matrixUidMatch&&f.matrixClaim&&f.strongDevice&&f.recentReauth
    ?allow('matrix-administration-only'):deny('matrix-denied');
 }
 // Matrix identity has no automatic authority over another tenant or ordinary
 // site actions. It must use a separately owner-scoped session for those.
 if(f.identity!=='verified-owner')return deny('separate-owner-context-required');
 if(!f.sameSite)return deny('site-mismatch');
 if(action==='metadata-read'||action==='license-review')return allow('owner-read-only');
 if(action==='recovery-review')return f.recoveryReviewed?allow('review-only-no-access-grant'):deny('recovery-not-reviewed');
 if(sensitive.has(action)){
   // Ordinary accounts may use accessible sign-in for read-only work; sensitive
   // actions need recent OS-backed device verification, never raw biometrics.
   // License expiry must not prevent protective revocation or renewal review.
   const protective=action==='key-revoke'||action==='device-revoke'||action==='license-change';
   return f.strongDevice&&f.recentReauth&&(protective||f.licenseCurrent)
    ?allow('sensitive-owner-proposal'):deny('strong-review-required');
 }
 return deny('unknown');
}
