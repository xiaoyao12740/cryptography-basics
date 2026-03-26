%main
mingwen=input('请输入你要加密的密文：','s');
key=[3,2;0,9];
alphabeta='abcdefghABCDEFGHIJKLMNOPQRSTUVWXYZijklmnopqrstuvwxyz,. ';
miwen=Encoder(mingwen,key,alphabeta);
disp([mingwen,'对应的密文为',miwen]);
%解密过程
%inv_key=calMatModinv(key,55);
%mingwen_2=Encoder(miwen,inv_key,alphabeta);
%disp([miwen,'解密后对应的明文为',mingwen_2]);
%上面三行等价于后面两行
mingwen_2=Decoder(miwen,key,alphabeta);
disp([miwen,'解密后对应的明文为',mingwen_2]);