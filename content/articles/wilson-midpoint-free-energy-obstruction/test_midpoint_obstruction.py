"""Exact rational calibration of the scalar gates, not Wilson continuum data."""
from fractions import Fraction as F
from itertools import product
from math import factorial
import unittest

def su2_character_moment(n):
    # multiplicity of the trivial representation in fundamental^n
    if n%2: return 0
    j=n//2
    return factorial(2*j)//(factorial(j)*factorial(j+1))

class MidpointObstructionTests(unittest.TestCase):
    def test_fundamental_tensor_invariants(self):
        self.assertEqual([su2_character_moment(n) for n in range(9)],
                         [1,0,1,0,2,0,5,0,14])
    def test_positive_su2_convolution_coefficient(self):
        # e^beta*kappa is an absolutely convergent series of nonnegative terms;
        # a finite partial sum certifies at least the first nonzero coefficient.
        for beta in [F(1,100),F(1,50),F(1,30)]:
            series=sum((beta/2)**n * F(su2_character_moment(n+1),2*factorial(n))
                       for n in range(10))
            self.assertGreaterEqual(series,beta/4)
            self.assertGreaterEqual((1-beta)*series,beta*(1-beta)/4)
    def test_spectral_moment_jensen(self):
        masses=[F(1,5),F(2,5),F(7,5)]
        eigen=[F(1,9),F(2,3),F(1,2)]
        q=sum(masses); c1=sum(p*l for p,l in zip(masses,eigen))
        for b in range(1,8):
            cb=sum(p*l**b for p,l in zip(masses,eigen))
            self.assertGreaterEqual(cb,c1**b/q**(b-1))
            self.assertGreaterEqual(cb,c1**b/4**(b-1))
    def test_pointwise_positive_kernel_comparison(self):
        w=[F(1,3),F(2,3)]; a=F(2,5); v=[a*w[0],F(1,2)]
        K=[[F(1),F(1,4)],[F(1,4),F(1)]]
        q=lambda z:sum(z[i]*K[i][j]*z[j] for i,j in product(range(2),repeat=2))
        self.assertGreaterEqual(q(v),a*a*q(w))
    def test_factor_graph_row_sum(self):
        # Exact path weights on a cycle, a stand-in for a Dobrushin matrix.
        n=5; beta=F(1,50); D=[[beta if (i-j)%n in (1,n-1) else F(0)
                                for j in range(n)] for i in range(n)]
        A=D; alpha=2*beta; acc=[F(0)]*n
        for _ in range(8):
            for i in range(n): acc[i]+=sum(A[i])
            A=[[sum(A[i][k]*D[k][j] for k in range(n)) for j in range(n)]
               for i in range(n)]
        self.assertTrue(all(x<=alpha/(1-alpha) for x in acc))
    def test_transverse_mean_chebyshev(self):
        # Independent +/-1 observations with mean 1/2: exact finite law.
        for m in [2,4,8]:
            law=[]
            for x in product([-1,1],repeat=m):
                p=F(3,4)**x.count(1)*F(1,4)**x.count(-1)
                law.append((F(sum(x),m),p))
            mean=sum(v*p for v,p in law); variance=sum((v-mean)**2*p for v,p in law)
            self.assertEqual(mean,F(1,2)); self.assertEqual(variance,F(3,4*m))
            self.assertLessEqual(sum(p for v,p in law if v<=0),variance/mean**2)
    def test_gap_without_global_affinity(self):
        # Independent binary reversible transition, r=3/5. Flip final signs.
        # Per coordinate affinity is 4/5 (exact); tensor gap stays 2/5.
        r=F(3,5); affinity=F(4,5)
        self.assertEqual(r*r+affinity*affinity,1)
        for m in [1,2,5,10]:
            self.assertEqual(max(r**k for k in range(1,m+1)),r)
            self.assertEqual(1-r,F(2,5))
            self.assertEqual(affinity**m,F(4**m,5**m))
    def test_affinity_disintegration_exact(self):
        # Densities from squared rational amplitudes; conditional terms exact.
        p=[[F(9,25),F(16,25)],[F(16,25),F(9,25)]]
        q=[[F(16,25),F(9,25)],[F(9,25),F(16,25)]]
        # observation marginals mu=(9/25,16/25), nu=(16/25,9/25)
        pm=[F(9,25),F(16,25)]; qm=list(reversed(pm)); roots=[F(12,25)]*2
        roots_cond=[[F(12,25)]*2,[F(12,25)]*2]
        for i in range(2):
            for j in range(2):
                self.assertEqual(roots_cond[i][j]**2,p[i][j]*q[i][j])
                self.assertEqual(roots[i]**2,pm[i]*qm[i])
        fine=sum(roots[i]*sum(roots_cond[i]) for i in range(2))
        marginal=sum(roots); omega=[x/marginal for x in roots]
        self.assertEqual(fine,marginal*sum(omega[i]*sum(roots_cond[i]) for i in range(2)))
        self.assertLessEqual(fine,marginal)
    def test_rare_history_affinity_budget(self):
        omega=[F(1,5),F(4,5)]; affinities=[F(3,4),F(1,100)]
        marginal=F(2,3)
        full=marginal*sum(p*r for p,r in zip(omega,affinities))
        self.assertGreaterEqual(full,marginal*omega[0]*affinities[0])
    def test_rectangle_scaling_threshold(self):
        # Algebra only: if m*c^2 >= 4*K*R^2, affinity <= 1/R.
        c=F(1,10); K=F(3); R=F(4)
        m=19200
        self.assertGreaterEqual(m*c*c,4*K*R*R)
        self.assertLessEqual(4*K/(m*c*c),1/R**2)

if __name__=='__main__': unittest.main()
