% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (![Y3] : ($true => (![Y4] : ($true => c_A(Y4)))))))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
