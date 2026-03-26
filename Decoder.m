function mingwen=Decoder(miwen,key,alphabeta)
m=length(alphabeta);
detKey=det(key);
% if gcd(detKey,m)~=1
%     disp('密钥矩阵不可逆，请核实密钥矩阵');
%     mingwen='';
%     return
% end
%在加密函数中进行过一次的判断，故无需再次判断
invKey=calMatModinv(key,m);
lm=length(miwen);
miwen_num=[];
for i=1:lm
    inum=find(miwen(i)==alphabeta);
    miwen_num=[miwen_num,inum-1];
end
miwen_mat=reshape(miwen_num,2,lm/2);
m=length(alphabeta);
mingwen_mat=mod(invKey*miwen_mat,m);
mingwen_num=reshape(mingwen_mat,1,lm);
mingwen=alphabeta(mingwen_num+1);
end