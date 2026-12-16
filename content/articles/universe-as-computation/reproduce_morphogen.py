import numpy as np
N = 80
D = 1.0
for k in (0.001, 0.004, 0.016):
    A = np.diag(np.full(N-2, 2*D+k))
    A += np.diag(np.full(N-3, -D), 1)
    A += np.diag(np.full(N-3, -D), -1)
    b = np.zeros(N-2)
    b[0] = D
    u = np.r_[1., np.linalg.solve(A, b), 0.]
    f = np.where(u >= .65, 0, np.where(u >= .25, 1, 2))
    print(k, np.bincount(f, minlength=3), u[39])
