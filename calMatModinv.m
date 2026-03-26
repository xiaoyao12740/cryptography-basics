function inv_A=calMatModinv(A,m)
detA=det(A);
if gcd(detA,m)~=1%最大公约数
    inv_A=0;
    return;
end
inv_detA=calNumModInv(detA,m);
bA=round(detA*inv(A));
inv_A=mod(inv_detA*bA,m);
end

