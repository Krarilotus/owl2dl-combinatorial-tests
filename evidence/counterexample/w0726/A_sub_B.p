% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_r(Y1, i_a) & ($true & (![Y2] : ~(p_r(Y1, Y2) & $false))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
