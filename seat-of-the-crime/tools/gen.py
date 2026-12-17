import random, itertools
from itertools import permutations
def space(people, cats):
    names=list(cats)
    out=[]
    for combo in itertools.product(*[list(permutations(cats[n])) for n in names]):
        out.append({n:dict(zip(people,c)) for n,c in zip(names,combo)})
    return out
def ent_val(sol, ent, cat, people):
    # ent: ('p',name) or (cat2,val)
    if ent[0]=='p': return sol[cat][ent[1]]
    c2,v=ent
    p=[q for q in people if sol[c2][q]==v][0]
    return sol[cat][p]
def make_pool(people,cats,numcat,desc,target):
    """desc(ent)->text. build clues true for target."""
    names=list(cats)
    ents=[('p',p) for p in people]+[(c,v) for c in names for v in cats[c]]
    pool=[]
    def add(text,f,weight=1):
        if f(target): pool.append((text,f,weight))
    # same/different person
    for a,b in itertools.combinations(ents,2):
        if a[0]==b[0]: continue
        def same(s,a=a,b=b):
            # person of a == person of b
            pa=a[1] if a[0]=='p' else [q for q in people if s[a[0]][q]==a[1]][0]
            pb=b[1] if b[0]=='p' else [q for q in people if s[b[0]][q]==b[1]][0]
            return pa==pb
        add(f"{desc(a,'subj')} {desc(b,'is')}.",same,'pos')
        add(f"{desc(a,'subj')} {desc(b,'isnot')}.",lambda s,f=same: not f(s),'neg')
    if numcat:
        nc=numcat
        for a,b in itertools.permutations([e for e in ents if e[0]!=nc],2):
            if a[0]==b[0] and a[0]!='p': continue
            if a==b: continue
            va=lambda s,a=a: ent_val(s,a,nc,people); vb=lambda s,b=b: ent_val(s,b,nc,people)
            add(desc(('cmp',a,b),'higher'),lambda s,va=va,vb=vb: va(s)>vb(s),'gt')
            step=sorted(cats[nc])[1]-sorted(cats[nc])[0]
            add(desc(('cmp',a,b),'onemore'),lambda s,va=va,vb=vb,st=step: va(s)==vb(s)+st,'one')
    return pool
def build(people,cats,numcat,desc,target,seed,attempts=3000):
    allsols=space(people,cats)
    N=len(allsols); FULL=(1<<N)-1
    pool=make_pool(people,cats,numcat,desc,target)
    masks=[]
    for text,f,kind in pool:
        m=0
        for i,sol in enumerate(allsols):
            if f(sol): m|=1<<i
        masks.append((text,m,kind))
    rnd=random.Random(seed)
    best=None
    for attempt in range(attempts):
        order=masks[:]; rnd.shuffle(order)
        chosen=[]; cur=FULL
        for c in order:
            n=cur&c[1]
            if n!=cur: chosen.append(c); cur=n
            if bin(cur).count('1')==1: break
        changed=True
        while changed:
            changed=False
            for c in chosen[:]:
                rest=[x for x in chosen if x is not c]; m=FULL
                for x in rest: m&=x[1]
                if bin(m).count('1')==1: chosen=rest; changed=True; break
        kinds=[c[2] for c in chosen]
        from collections import Counter
        cnt=Counter(kinds)
        score=len(chosen)+3*cnt['pos']+sum(max(0,v-2)*2 for v in cnt.values())
        if best is None or score<best[0]: best=(score,chosen)
    chosen=best[1]
    m=FULL
    for x in chosen: m&=x[1]
    assert bin(m).count('1')==1
    return [c[0][0].upper()+c[0][1:] for c in chosen]
