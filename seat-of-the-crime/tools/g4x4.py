from solver import *
w=who
def report(P,C,clues):
    r=solve(P,C,clues); print('solutions',len(r)); [print(x) for x in r[:3]]
    print('necessity',[len(solve(P,C,clues[:i]+clues[i+1:])) for i in range(len(clues))])

print('=== 21 fridge bandits')
P=['Alma','Boris','Cleo','Dmitri']
C={'item':['yogurt','sushi','cheesecake','pickles'],'floor':[2,3,4,5]}
report(P,C,[
 lambda s: s['floor']['Alma']==s['floor'][w(s,'item','sushi')]+1,        # Alma works one floor above the sushi thief
 lambda s: s['item']['Boris'] not in ('yogurt','cheesecake'),            # Boris took neither yogurt nor cheesecake
 lambda s: s['floor'][w(s,'item','pickles')]==5,                         # pickles thief on top floor 5
 lambda s: s['floor']['Cleo']<s['floor']['Dmitri'],                      # Cleo works below Dmitri
 lambda s: s['item']['Cleo']!='sushi',                                    # Cleo didn't take sushi
 lambda s: s['floor']['Dmitri']!=5,                                       # Dmitri not on 5
])
print('=== 27 restroom reviewers')
P=['Ann','Bo','Cass','Dev']
C={'place':["Luigi's",'Golden Wok','Taco Loco','The Grill'],'stars':[2,3,4,5]}
report(P,C,[
 lambda s: s['stars'][w(s,'place','Golden Wok')]==s['stars']['Bo']+1,  # Golden Wok got one star more than Bo's review
 lambda s: s['place']['Ann']!="Luigi's" and s['stars']['Ann']!=5,       # Ann didn't review Luigi's, didn't give 5
 lambda s: s['stars'][w(s,'place','Taco Loco')]==2,                     # Taco Loco got 2
 lambda s: s['place']['Cass'] in ('Taco Loco','The Grill'),             # Cass reviewed Taco Loco or The Grill
 lambda s: s['stars']['Dev']>s['stars']['Cass'],                        # Dev gave more stars than Cass
 lambda s: s['stars']['Dev']!=5,                                         # Dev didn't give 5
])
print('=== 34 hoarders')
P=['Ruth','Sam','Tess','Uri']
C={'store':['Bulk Barn','Corner Shop','MegaMart','Pharmacy'],'rolls':[12,24,36,48]}
report(P,C,[
 lambda s: s['rolls'][w(s,'store','Corner Shop')]==12,                  # corner shop smallest
 lambda s: s['rolls']['Sam']==s['rolls']['Tess']+24,                    # Sam bought 24 more than Tess
 lambda s: s['store']['Ruth']!='MegaMart' and s['rolls']['Ruth']!=12,  
 lambda s: s['rolls'][w(s,'store','Pharmacy')]<s['rolls'][w(s,'store','Bulk Barn')],
 lambda s: s['store']['Uri']=='Pharmacy' or s['store']['Uri']=='Corner Shop',
 lambda s: s['store']['Sam']!='Bulk Barn',
])
