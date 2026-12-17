% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ((?[Y3, Y4] : (p_r(Y2, Y3) & c_A(Y3) & p_r(Y2, Y4) & c_A(Y4) & (Y3 != Y4))) & (![Y5, Y6, Y7] : ((p_r(Y2, Y5) & c_A(Y5) & p_r(Y2, Y6) & c_A(Y6) & p_r(Y2, Y7) & c_A(Y7)) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
fof(ax_2, axiom, (![X8, X9, Y10] : ((p_r(X8, Y10) & p_r(X9, Y10)) => (X8 = X9)))).
