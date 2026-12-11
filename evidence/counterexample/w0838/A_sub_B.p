% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (?[Y1] : ($true & (![Y2] : ($true => c_A(Y2)))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
