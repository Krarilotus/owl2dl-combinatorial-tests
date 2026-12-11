% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => ($true & (![Y3] : ~(p_s(Y2, Y3) & ($true & (![Y4] : ~(p_r(Y3, Y4) & $false))))))))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
