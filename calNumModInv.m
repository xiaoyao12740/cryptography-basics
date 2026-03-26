function inv_a=calNumModInv(a,m)
if gcd(a,m)~=1
    inv_a=0;
    return;
end
for k=1:m-1
    if mod(a*k,m)==1
        inv_a=k;
        break
    end
end