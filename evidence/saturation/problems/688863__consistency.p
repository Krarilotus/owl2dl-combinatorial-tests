% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y3, X1) & c_A(Y3) & p_r(Y4, X1) & c_A(Y4) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y5, X1) & c_A(Y5) & p_r(Y6, X1) & c_A(Y6) & p_r(Y7, X1) & c_A(Y7)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8, Y9, Y10] : ((p_r(X8, Y9) & p_r(X8, Y10)) => (Y9 = Y10)))).
