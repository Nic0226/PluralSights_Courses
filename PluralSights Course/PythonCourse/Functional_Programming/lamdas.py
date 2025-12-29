import dis

#def f(x):
#    return x.g(lambda x: x.good, lambda x: x.member)
#dis.dis(f)

def l1(x): return x.good
def l2(x): return x.member
def f(x): return x.g(l1,l2)
dis.dis(f)