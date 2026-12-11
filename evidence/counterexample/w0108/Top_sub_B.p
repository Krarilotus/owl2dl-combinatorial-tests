% Question: T_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : ($true <=> ((X1 = i_a) | (X1 = i_b))))).
fof(query, axiom, (?[XQ] : ~c_B(XQ))).
