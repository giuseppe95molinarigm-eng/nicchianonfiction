from solver import *
P=['Pete','Polly','Pablo']
C={'street':['Elm','Oak','Pine'],'time':[9,11,13]}
w=who
clues=[
 lambda s: s['time']['Polly']<s['time'][w(s,'street','Pine')],   # Polly's job was earlier than the Pine St job
 lambda s: s['time']['Pablo']!=9,                                  # Pablo didn't work at 9
 lambda s: s['street'][w(s,'time',11)]=='Elm',                     # 11am job on Elm
 lambda s: s['street']['Pete']!='Elm',
 lambda s: s['street']['Pablo']!='Elm',
]
r=solve(P,C,clues); print(len(r)); [print(x) for x in r]
for i in range(len(clues)):
    print('without',i+1,len(solve(P,C,clues[:i]+clues[i+1:])))
