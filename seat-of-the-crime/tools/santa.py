from itertools import permutations
P=['Hal','Ivy','Jun','Kat','Lee']
GI=['brush','mug','socks','candle','puzzle']
sols=[]
for rec in permutations(P):
    if any(a==b for a,b in zip(P,rec)): continue
    R=dict(zip(P,rec))
    for g in permutations(GI):
        Gf=dict(zip(P,g)); sols.append((R,Gf))
def giver(Gf,item): return [p for p in P if Gf[p]==item][0]
def recv_of(R,p): return [q for q in P if R[q]==p][0]  # who gave to p
clues=[
 lambda R,G: R[giver(G,'brush')]=='Lee',            # brush went to Lee (the boss) -- given fact
 lambda R,G: G['Hal']=='socks' or R['Hal']=='Ivy',   # placeholder
]
clues=[
 lambda R,G: R[giver(G,'brush')]=='Lee',                 # 1 the brush was for Lee
 lambda R,G: R['Lee']==giver(G,'mug'),                   # 2 Lee gave his gift to the person who gave the mug
 lambda R,G: G['Ivy']=='candle',                         # 3 Ivy gave the candle
 lambda R,G: R['Ivy']=='Hal',                            # 4 Ivy's gift went to Hal
 lambda R,G: G[recv_of(R,'Kat')]=='socks',               # 5 Kat received socks
 lambda R,G: R['Hal'] not in ('Lee','Kat'),              # 6 Hal gave neither to Lee nor to Kat
 lambda R,G: G['Jun']!='mug',                            # 7 Jun didn't give the mug
]
def run(cl): return [s for s in sols if all(c(*s) for c in cl)]
r=run(clues); print(len(r)); [print(x) for x in r]
print([len(run(clues[:i]+clues[i+1:])) for i in range(len(clues))])
