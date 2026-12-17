from gen import *
import json,sys
out={}
def mk(key,people,cats,numcat,target,nouns,seed):
    def desc(e,mode):
        if e[0]=='cmp':
            a,b=e[1],e[2]
            return nouns['cmp'][mode].format(A=nouns['name'](a,'subj'),B=nouns['name'](b,'obj'))
        n=nouns['name'](e,'subj' if mode=='subj' else 'obj')
        if mode=='subj': return n
        if mode=='is': return nouns['is'](e,True)
        if mode=='isnot': return nouns['is'](e,False)
    clues=build(people,cats,numcat,desc,target,seed)
    out[key]={'clues':clues,'target':target}
    print(key); [print(' -',c) for c in clues]

# 21 fridge
P=['Alma','Boris','Cleo','Dmitri']
C={'item':['yogurt','sushi','cheesecake','pickles'],'floor':[2,3,4,5]}
T={'item':{'Alma':'cheesecake','Boris':'pickles','Cleo':'sushi','Dmitri':'yogurt'},'floor':{'Alma':3,'Boris':5,'Cleo':2,'Dmitri':4}}
def name21(e,role):
    if e[0]=='p': return e[1]
    if e[0]=='item': return f"the {e[1]} thief"
    if e[0]=='floor': return f"the floor-{e[1]} worker"
def is21(e,pos):
    if e[0]=='item': return ("took the " if pos else "didn't take the ")+e[1]
    if e[0]=='floor': return ("works on floor " if pos else "doesn't work on floor ")+str(e[1])
    if e[0]=='p': return ("is " if pos else "isn't ")+e[1]
mk('21',P,C,'floor',T,{'name':name21,'is':is21,'cmp':{'higher':"{A} works on a higher floor than {B}.",'onemore':"{A} works exactly one floor above {B}."}},21)

# 27 reviewers
P=['Ann','Bo','Cass','Dev']
C={'place':["Luigi's",'Golden Wok','Taco Loco','The Grill'],'stars':[2,3,4,5]}
T={'place':{'Ann':'Taco Loco','Bo':"Luigi's",'Cass':'The Grill','Dev':'Golden Wok'},'stars':{'Ann':3,'Bo':5,'Cass':2,'Dev':4}}
def name27(e,role):
    if e[0]=='p': return e[1]
    if e[0]=='place': return f"the {e[1]} reviewer" if not e[1].startswith('The') else f"the reviewer of {e[1]}"
    if e[0]=='stars': return f"the {e[1]}-star reviewer"
def is27(e,pos):
    if e[0]=='place': return ("reviewed " if pos else "didn't review ")+e[1]
    if e[0]=='stars': return ("gave " if pos else "didn't give ")+f"{e[1]} stars"
    if e[0]=='p': return ("is " if pos else "isn't ")+e[1]
mk('27',P,C,'stars',T,{'name':name27,'is':is27,'cmp':{'higher':"{A} gave more stars than {B}.",'onemore':"{A} gave exactly one star more than {B}."}},27)

# 34 hoarders
P=['Ruth','Sam','Tess','Uri']
C={'store':['Bulk Barn','Corner Shop','MegaMart','Pharmacy'],'rolls':[12,24,36,48]}
T={'store':{'Ruth':'Pharmacy','Sam':'MegaMart','Tess':'Corner Shop','Uri':'Bulk Barn'},'rolls':{'Ruth':24,'Sam':48,'Tess':12,'Uri':36}}
def name34(e,role):
    if e[0]=='p': return e[1]
    if e[0]=='store': return f"the {e[1]} shopper"
    if e[0]=='rolls': return f"the person who bought {e[1]} rolls"
def is34(e,pos):
    if e[0]=='store': return ("shopped at " if pos else "didn't shop at ")+e[1]
    if e[0]=='rolls': return ("bought " if pos else "didn't buy ")+f"{e[1]} rolls"
    if e[0]=='p': return ("is " if pos else "isn't ")+e[1]
mk('34',P,C,'rolls',T,{'name':name34,'is':is34,'cmp':{'higher':"{A} bought more rolls than {B}.",'onemore':"{A} bought exactly 12 more rolls than {B}."}},34)

# 44 county fair 5x5
P=['Abe','Birdie','Clem','Dottie','Earl']
C={'snack':['corn dog','funnel cake','cotton candy','lemonade','turkey leg'],'booth':[1,2,3,4,5]}
T={'snack':{'Abe':'turkey leg','Birdie':'cotton candy','Clem':'lemonade','Dottie':'corn dog','Earl':'funnel cake'},'booth':{'Abe':4,'Birdie':1,'Clem':3,'Dottie':5,'Earl':2}}
def name44(e,role):
    if e[0]=='p': return e[1]
    if e[0]=='snack': return f"the {e[1]} eater" if e[1]!='lemonade' else "the lemonade drinker"
    if e[0]=='booth': return f"whoever was in Toilet {e[1]}" if role=='subj' else f"whoever was in Toilet {e[1]}"
def is44(e,pos):
    if e[0]=='snack': return ("had the " if pos else "didn't have the ")+e[1]
    if e[0]=='booth': return ("was in Toilet " if pos else "wasn't in Toilet ")+str(e[1])
    if e[0]=='p': return ("is " if pos else "isn't ")+e[1]
mk("44",P,C,'booth',T,{'name':name44,'is':is44,'cmp':{'higher':"{A} was in a higher-numbered toilet than {B}.",'onemore':"{A} was in the toilet immediately to the right of {B}'s."}},44)
json.dump(out,open('grids.json','w'),indent=1)
