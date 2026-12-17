from itertools import permutations
def solve(people, cats, clues):
    """cats: dict name->list of values. Returns list of solutions (dict cat->dict person->value)."""
    names=list(cats)
    sols=[]
    def rec(i, cur):
        if i==len(names):
            if all(c(cur) for c in clues): sols.append({k:dict(v) for k,v in cur.items()})
            return
        for perm in permutations(cats[names[i]]):
            cur[names[i]]=dict(zip(people,perm)); rec(i+1,cur)
    rec(0,{})
    return sols
def who(sol,cat,val):
    return [p for p,v in sol[cat].items() if v==val][0]
