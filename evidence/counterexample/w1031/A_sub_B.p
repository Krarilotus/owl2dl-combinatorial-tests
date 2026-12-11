% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_r(Y2, Y3) & ($true & (![Y4] : ~(p_r(Y3, Y4) & $false))))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
