#!/usr/bin/env python3
"""Separate synthetic intent-operation suggestion experiment; never an edit authority."""
import collections, json, math, re
LABELS=("replace_text","prefix_text","suffix_text")
# Exact authored phrase sets are disjoint; lexical and template families overlap.
TRAIN={
 "replace_text":["replace the heading with sample copy","change the paragraph to sample copy","rewrite the caption as sample copy","set the whole label to sample copy","swap the title for sample copy","substitute the existing phrase","replace all current text","revise the entire body","overwrite the old wording","make the title say sample copy"],
 "prefix_text":["prepend a phrase to the heading","put sample copy before the current text","insert a leading phrase","start the caption with sample copy","prefix the paragraph with sample copy","attach a phrase at the beginning","add words ahead of the old wording","place sample copy in front of the label","before the original words add sample copy","insert an opening phrase"],
 "suffix_text":["append a phrase to the heading","put sample copy after the current text","insert a trailing phrase","finish the caption with sample copy","suffix the paragraph with sample copy","attach a phrase at the end","add words following the old wording","place sample copy behind the label","after the original words add sample copy","insert a closing phrase"]}
DEV={
 "replace_text":["change the label completely","replace the old caption","make the heading say sample copy","substitute sample content"],
 "prefix_text":["add a phrase at the beginning","put the lead phrase ahead of the heading","prepend the title with sample copy","place the phrase in front of the current wording"],
 "suffix_text":["add a phrase at the end","put the closing phrase following the heading","append the title with sample copy","place the phrase behind the current wording"]}
HOLDOUT={
 "replace_text":["rewrite the entire heading","make the paragraph say sample copy","swap the label for sample wording","set the body to sample copy","revise the whole caption","substitute new words for existing text","overwrite the heading","change the caption to sample text"],
 "prefix_text":["start the title with new words","place sample words before the paragraph","put new copy in front of the title","add a leading phrase","prefix the existing label","insert an opening phrase ahead of text","prepend to the old wording","attach sample copy at the beginning"],
 "suffix_text":["finish the title with new words","place sample words after the paragraph","put new copy behind the title","add a trailing phrase","suffix the existing label","insert a closing phrase following text","append to the old wording","attach sample copy at the end"]}
DEV_UNCLEAR=["add sample copy","edit the title","replace and append words","before and after","move it","change the layout"]
HOLDOUT_UNCLEAR=["do something with the title","add this text somewhere","make everything better","replace or prepend","prefix then suffix","change the security policy","edit all buttons","send the update"]
CUES={
 "replace_text":r"\b(?:replace|change|rewrite|set|swap|substitute|revise|overwrite|make)\b",
 "prefix_text":r"\b(?:prepend|prefix|before|leading|start|beginning|ahead|in front|opening)\b",
 "suffix_text":r"\b(?:append|suffix|after|trailing|finish|end|following|behind|closing)\b"}
# Strong explicit language rules plus a small denylist; not a complete NL parser.
def baseline(text):
    text=text.lower()
    if re.search(r"\b(?:security|policy|layout|buttons?|send|all)\b",text):return None
    hits=[k for k,v in CUES.items() if re.search(v,text)]
    return hits[0] if len(hits)==1 else None
def tokenize(s):return re.findall(r"[a-z]+",s.lower())
def fit():
    count={k:collections.Counter(t for phrase in TRAIN[k] for t in tokenize(phrase)) for k in LABELS}
    vocab=set().union(*(set(v) for v in count.values()))
    return count,vocab
def scored(text,model):
    count,vocab=model; words=[w for w in tokenize(text) if w in vocab]
    if not words:return None,0.
    scores=[]
    for label in LABELS:
        denom=sum(count[label].values())+len(vocab)
        score=sum(math.log((count[label][w]+1)/denom) for w in words)
        scores.append((score,label))
    scores.sort(reverse=True)
    return scores[0][1],scores[0][0]-scores[1][0]
def suggest(text,model,threshold):
    label,margin=scored(text,model)
    return label if margin>=threshold else None
def evaluate(dataset,unclear,fn):
    examples=[(s,label) for label,rows in dataset.items() for s in rows]
    predictions=[(s,y,fn(s)) for s,y in examples]
    return {"known":len(predictions),"correct":sum(y==p for _,y,p in predictions),
        "wrong":sum(p is not None and y!=p for _,y,p in predictions),
        "abstained_known":sum(p is None for _,_,p in predictions),
        "unclear":len(unclear),"unclear_abstained":sum(fn(s) is None for s in unclear)}
def main():
    train={s for rows in TRAIN.values() for s in rows}
    dev={s for rows in DEV.values() for s in rows}|set(DEV_UNCLEAR)
    held={s for rows in HOLDOUT.values() for s in rows}|set(HOLDOUT_UNCLEAR)
    assert train.isdisjoint(dev|held) and dev.isdisjoint(held)
    model=fit()
    thresholds=[.25,.5,1.,1.5,2.,3.,4.]
    development=[(evaluate(DEV,DEV_UNCLEAR,lambda s,t=t:suggest(s,model,t)),t) for t in thresholds]
    # Favor refusal for ambiguous/out-of-scope inputs (no automatic execution).
    selected=max(development,key=lambda x:(x[0]["correct"]-2*x[0]["wrong"]-3*(x[0]["unclear"]-x[0]["unclear_abstained"]),x[1]))
    threshold=selected[1]
    held_baseline=evaluate(HOLDOUT,HOLDOUT_UNCLEAR,baseline)
    held_learn=evaluate(HOLDOUT,HOLDOUT_UNCLEAR,lambda s:suggest(s,model,threshold))
    promoted=False # Never hand control to a synthetic lexical classifier.
    print(json.dumps({"scope":"synthetic lexical operation suggestions, never an authorization or edit execution",
        "train":sum(map(len,TRAIN.values())),"development":selected[0],"selected_development_margin":threshold,
        "development_rule_baseline":evaluate(DEV,DEV_UNCLEAR,baseline),
        "heldout_rule_baseline":held_baseline,"heldout_learned_candidate":held_learn,
        "typed_operation_baseline":"explicit trusted operation is deterministic and does not need a learner",
        "promotion":promoted,"exact_phrase_sets_disjoint":True,
        "limits":"Hand-authored artificial phrases, familiar lexical cues, no user data or semantic generalization. Router suggests only. Actual editor requires independent typed scope/hash/operation approval."},indent=2))
if __name__=="__main__":main()

