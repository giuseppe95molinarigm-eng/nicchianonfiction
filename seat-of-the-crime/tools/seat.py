from itertools import permutations
G=['Baron','Countess','Doctor','Ellis','Fitz']
def nb(a,b): return (a-b)%6 in (1,5)
def across(a,b): return (a-b)%6==3
clues=[
 lambda s: across(s['Baron'],s['Countess']),
 lambda s: nb(s['Doctor'],1),
 lambda s: not nb(s['Ellis'],s['Doctor']),
 lambda s: nb(s['Fitz'],s['Baron']),
 lambda s: s['Countess']>s['Baron'],
]
def run(cl):
    return [s for p in permutations([2,3,4,5,6]) for s in [dict(zip(G,p))] if all(c(s) for c in cl)]
r=run(clues); print(len(r),r)
print([len(run(clues[:i]+clues[i+1:])) for i in range(len(clues))])
