P='ABCDE'
def check(stmts, nlies=2, thief_liar=True):
    res=[]
    for X in P:
        # truth values may self-reference; iterate over all truth assignments and keep consistent
        import itertools
        for tv in itertools.product([True,False],repeat=5):
            t=dict(zip(P,tv))
            if all(stmts[p](X,t)==t[p] for p in P) and list(tv).count(False)==nlies and (not thief_liar or not t[X]):
                res.append((X,''.join('T' if v else 'L' for v in tv)))
    return res
S={
 'A':lambda X,t: X in 'DE',        # Archer: thief is Delphine or Ezra
 'B':lambda X,t: t['A'],           # Beatriz: Archer is telling the truth
 'C':lambda X,t: X!='C',           # Cosmo: I'm not the thief
 'D':lambda X,t: X=='E',           # Delphine: Ezra is the thief
 'E':lambda X,t: not t['C'],       # Ezra: Cosmo is lying
}
print(check(S))
