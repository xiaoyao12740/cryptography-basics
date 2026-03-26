function print_modinv(k,m)
for k=0:m-1
    inv_k=calNumModinv(k,m);
    if inv_k==0
        fprintf('%d不存在%d逆\n',k,m);
    else
        fprintf('%d的模%d逆为%d',k,m,inv_k);
    end
end