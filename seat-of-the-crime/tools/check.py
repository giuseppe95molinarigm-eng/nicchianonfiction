import typst, json
q=json.loads(typst.query('book.typ','<pagemap>',field='value',font_paths=['fonts']))[0]
bad=[c for c in q['cases'] if c[1]%2 or c[2]!=c[1]+1]
print('first/last case pages',q['cases'][0],q['cases'][-1],'sol',q['sol'],'log',q['log'],'total',q['total'])
print('BAD spreads:',bad)
