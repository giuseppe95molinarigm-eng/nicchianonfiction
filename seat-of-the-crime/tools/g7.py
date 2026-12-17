from solver import *
P=['Abbott','Bright','Cole']
C={'stall':[1,2,3],'read':['crossword','sports','romance']}
w=who
clues=[
 lambda s: s['stall'][w(s,'read','romance')]==1,             # romance reader in stall 1
 lambda s: s['read']['Cole']!='crossword',                   # Cole wasn't doing the crossword
 lambda s: s['stall']['Abbott']<s['stall']['Bright'],        # Abbott lower stall than Bright
 lambda s: abs(s['stall']['Bright']-s['stall'][w(s,'read','crossword')])==1,  # Bright next to crossword fan
]
r=solve(P,C,clues); print(len(r)); [print(x) for x in r]
for i in range(len(clues)):
    print('without',i+1,len(solve(P,C,clues[:i]+clues[i+1:])))
