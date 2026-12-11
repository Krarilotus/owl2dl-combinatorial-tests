% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, ($true & (![Y1] : ~(p_s(Y1, i_a) & $false)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
