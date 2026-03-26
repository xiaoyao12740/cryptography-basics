function miwen=Encoder(mingwen,key,alphabeta)
m=length(alphabeta);
detKey=det(key);
if gcd(detKey,m)~=1
    disp('ÃÜÔ¿¾ØÕó²»¿ÉÄæ£¬ÇëºËÊµÃÜÔ¿¾ØÕó');
    miwen='';
    return
end
lm=length(mingwen);
if mod(lm,2)==1
    mingwen=[mingwen,mingwen(end)];
    lm=lm+1;
end
mingwen_num=[];
for i=1:lm
    inum=find(mingwen(i)==alphabeta);
    mingwen_num=[mingwen_num,inum-1];
end
mingwen_mat=reshape(mingwen_num,2,lm/2);
m=length(alphabeta);
miwen_mat=mod(key*mingwen_mat,m);
miwen_num=reshape(miwen_mat,1,lm);
miwen=alphabeta(miwen_num+1);
end

