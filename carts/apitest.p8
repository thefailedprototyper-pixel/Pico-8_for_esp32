pico-8 cartridge // http://www.pico-8.com
version 8
__lua__
fl={} np=0 nf=0 pg=1 sc=0 bc=0
function T(n,c) if c then np=np+1 printh("PASS "..n) else nf=nf+1 fl[#fl+1]=n printh("FAIL "..n) end end
function E(a,b) local d=a-b if d<0 then d=-d end return d<0.01 end
function G(n,f) printh("RUN "..n) local ok=pcall(f) if not ok then nf=nf+1 fl[#fl+1]=n.." ERR" printh("ERR "..n) end end
function X(n,f) T(n.." exists",f~=nil) end
function C(x0,y0,x1,y1,c) local k=0 for y=y0,y1 do for x=x0,x1 do if pget(x,y)==c then k=k+1 end end end return k end
function RS() cls() pal() palt() clip() camera() fillp() color(7) end
if not pcall then pcall=function(f) f() return true end end
function EX() X("clip",clip) X("pget",pget) X("pset",pset) X("sget",sget) X("sset",sset) X("fget",fget) X("fset",fset) X("print",print) X("cursor",cursor) X("color",color) X("cls",cls) X("camera",camera) X("circ",circ) X("circfill",circfill) X("oval",oval) X("ovalfill",ovalfill) X("line",line) X("rect",rect) X("rectfill",rectfill) X("pal",pal) X("palt",palt) X("spr",spr) X("sspr",sspr) X("fillp",fillp) X("tline",tline) X("map",map) X("mget",mget) X("mset",mset) X("btn",btn) X("btnp",btnp) X("sfx",sfx) X("music",music) X("max",max) X("min",min) X("mid",mid) X("flr",flr) X("ceil",ceil) X("cos",cos) X("sin",sin) X("atan2",atan2) X("sqrt",sqrt) X("abs",abs) X("rnd",rnd) X("srand",srand) X("sgn",sgn) X("band",band) X("bor",bor) X("bxor",bxor) X("bnot",bnot) X("shl",shl) X("shr",shr) X("lshr",lshr) X("rotl",rotl) X("rotr",rotr) X("add",add) X("del",del) X("deli",deli) X("count",count) X("all",all) X("foreach",foreach) X("pairs",pairs) X("unpack",unpack) X("pack",pack) X("select",select) X("sub",sub) X("tostr",tostr) X("tonum",tonum) X("chr",chr) X("ord",ord) X("split",split) X("type",type) X("setmetatable",setmetatable) X("getmetatable",getmetatable) X("rawget",rawget) X("rawset",rawset) X("rawequal",rawequal) X("rawlen",rawlen) X("cocreate",cocreate) X("coresume",coresume) X("costatus",costatus) X("yield",yield) X("assert",assert) X("pcall",pcall) X("time",time) X("t",t) X("stat",stat) X("printh",printh) X("extcmd",extcmd) X("flip",flip) X("menuitem",menuitem) X("stop",stop) X("reset",reset) X("run",run) X("cartdata",cartdata) X("dget",dget) X("dset",dset) X("peek",peek) X("poke",poke) X("peek2",peek2) X("poke2",poke2) X("peek4",peek4) X("poke4",poke4) X("memcpy",memcpy) X("memset",memset) X("reload",reload) X("cstore",cstore) end
function M1()
G("math flr ceil",function() T("flr+",flr(3.7)==3) T("flr-",flr(-3.2)==-4) T("ceil+",ceil(3.2)==4) T("ceil-",ceil(-3.7)==-3) end)
G("math abs sgn",function() T("abs",abs(-5)==5) T("sgn-",sgn(-3)==-1) T("sgn+",sgn(2)==1) T("sgn0",sgn(0)==1) end)
G("math minmax",function() T("max",max(1,5)==5) T("min",min(1,5)==1) T("mid a",mid(1,5,3)==3) T("mid b",mid(5,1,3)==3) T("mid c",mid(1,2,9)==2) end)
G("math sqrt",function() T("sqrt16",E(sqrt(16),4)) T("sqrt0",sqrt(0)==0) T("sqrt2",E(sqrt(2),1.414)) end)
G("math trig",function() T("sin0",E(sin(0),0)) T("sin.25",E(sin(0.25),-1)) T("cos0",E(cos(0),1)) T("cos.5",E(cos(0.5),-1)) T("atan2 a",E(atan2(1,0),0)) T("atan2 b",E(atan2(0,-1),0.25)) end)
G("math rnd",function() local r=rnd() T("rnd01",r>=0 and r<1) T("rnd10",rnd(10)<10) srand(5) local a=rnd() srand(5) local b=rnd() T("srand",a==b) end)
G("math bits",function() T("band",band(12,10)==8) T("bor",bor(12,10)==14) T("bxor",bxor(12,10)==6) T("bnot2",bnot(bnot(5))==5) T("shl",shl(1,4)==16) T("shr",shr(16,2)==4) T("lshr",lshr(8,1)==4) T("rotl",rotl(1,1)==2) T("rotr",rotr(2,1)==1) end)
G("math ops",function() T("intdiv",7\2==3) T("mod",7%3==1) T("mod neg",(-1)%3==2) T("pow",2^3==8) T("shl op",1<<3==8) T("shr op",16>>2==4) end)
end
function M2()
G("tbl add del",function() local t={} add(t,5) add(t,7) T("add",#t==2 and t[2]==7) del(t,5) T("del",#t==1 and t[1]==7) end)
G("tbl deli",function() local t={5,6,7} local v=deli(t,1) T("deli",v==5 and #t==2 and t[1]==6) end)
G("tbl count",function() T("count",count({1,2,3})==3) end)
G("tbl all",function() local s=0 for v in all({1,2,3}) do s=s+v end T("all",s==6) end)
G("tbl foreach",function() local s=0 foreach({1,2,3},function(v) s=s+v end) T("foreach",s==6) end)
G("tbl pairs",function() local s=0 for k,v in pairs({a=1,b=2}) do s=s+v end T("pairs",s==3) end)
G("tbl unpack",function() local a,b,c=unpack({1,2,3}) T("unpack",c==3 and a==1) end)
G("tbl pack",function() local p=pack(1,2,3) T("pack",p[3]==3 and #p==3) end)
G("tbl select",function() T("select #",select("#",1,2,3)==3) local a=select(2,"a","b","c") T("select n",a=="b") end)
G("tbl meta",function() local t=setmetatable({},{__index=function() return 7 end}) T("setmt",t.x==7) T("getmt",getmetatable(t)~=nil) T("rawget",rawget(t,"x")==nil) rawset(t,"y",3) T("rawset",t.y==3) T("rawequal",rawequal(t,t)) T("rawlen",rawlen({1,2})==2) end)
G("type",function() T("type n",type(1)=="number") T("type s",type("a")=="string") T("type t",type({})=="table") T("type nil",type(nil)=="nil") T("type f",type(print)=="function") T("type b",type(true)=="boolean") end)
end
function M3()
G("str sub",function() T("sub 2,3",sub("hello",2,3)=="el") T("sub -2",sub("hello",-2)=="lo") T("sub 2",sub("hello",2)=="ello") end)
G("str tostr",function() T("tostr int",tostr(12)=="12") T("tostr frac",tostr(1.5)=="1.5") T("tostr bool",tostr(true)=="true") T("tostr hex",tostr(16,true)=="0x0010.0000") end)
G("str tonum",function() T("tonum s",tonum("12")==12) T("tonum hex",tonum("0x10")==16) T("tonum bad",tonum("abc")==nil) T("tonum n",tonum(5)==5) end)
G("str chr ord",function() T("chr",chr(65)=="A") T("ord",ord("A")==65) T("ord idx",ord("abc",2)==98) T("chr multi",chr(72,105)=="Hi") end)
G("str split",function() local a=split("a,b,c") T("split def",a[2]=="b" and #a==3) local b=split("1,2,3") T("split num",b[2]==2) local c=split("a|b","|") T("split sep",c[2]=="b") end)
G("str misc",function() T("concat","ab".."cd"=="abcd") T("len",#"hello"==5) end)
G("coroutine",function() local c=cocreate(function() yield(1) yield(2) end) local ok,v=coresume(c) T("co 1",ok and v==1) ok,v=coresume(c) T("co 2",v==2) T("co susp",costatus(c)=="suspended") coresume(c) T("co dead",costatus(c)=="dead") end)
G("assert",function() T("assert ok",pcall(function() assert(true) end)) T("assert err",not pcall(function() assert(false) end)) end)
end
function M4()
G("mem poke peek",function() poke(0x4300,42) T("peek",peek(0x4300)==42) poke(0x4301,1,2,3) T("poke multi",peek(0x4303)==3) local a,b=peek(0x4301,2) T("peek multi",a==1 and b==2) end)
G("mem peek2 poke2",function() poke2(0x4310,0x1234) T("peek2",peek2(0x4310)==0x1234) end)
G("mem peek4 poke4",function() poke4(0x4320,1.5) T("peek4",peek4(0x4320)==1.5) end)
G("mem memcpy",function() poke(0x4330,9) poke(0x4331,8) memcpy(0x4340,0x4330,2) T("memcpy",peek(0x4340)==9 and peek(0x4341)==8) end)
G("mem memset",function() memset(0x4350,7,4) T("memset",peek(0x4350)==7 and peek(0x4353)==7 and peek(0x4354)~=7) end)
G("mem sprite ram",function() T("sprite nibble",peek(0)==33) sset(0,20,5) sset(1,20,6) T("sset peek",peek(20*64)==0x65) sset(0,20,0) sset(1,20,0) end)
G("mem screen",function() cls() pset(0,0,3) pset(1,0,4) T("screen peek",peek(0x6000)==0x43) end)
G("cartdata",function() cartdata("pico_apitest") local b=dget(10) bc=b dset(10,b+1) dset(5,1234) T("dget",dget(5)==1234) T("dget type",type(dget(60))=="number") end)
G("reload",function() sset(0,0,9) reload(0,0,1) T("reload range",sget(0,0)==1) sset(0,0,9) sset(0,5,9) reload() T("reload all",sget(0,0)==1 and sget(0,5)==0) mset(0,0,9) reload(0x2000,0x2000,1) T("reload map",mget(0,0)==1) end)
G("cstore",function() cstore(0,0,1) T("cstore",true) end)
end
function M5()
G("gfx cls pset pget",function() RS() cls(5) T("cls col",pget(10,10)==5) cls() T("cls 0",pget(10,10)==0) pset(3,4,8) T("pset",pget(3,4)==8) color(9) pset(5,5) T("pset pen",pget(5,5)==9) end)
G("gfx color",function() RS() local o=color(8) T("color ret",type(o)=="number") pset(7,7) T("color use",pget(7,7)==8) end)
G("gfx line",function() RS() line(0,0,10,0,7) T("line h",pget(5,0)==7) line(20,20,20,30,6) T("line v",pget(20,25)==6) line(40,40,50,50,3) T("line d",pget(45,45)==3) end)
G("gfx rect",function() RS() rect(10,10,20,20,6) T("rect edge",pget(15,10)==6 and pget(10,15)==6) T("rect hole",pget(15,15)==0) end)
G("gfx rectfill",function() RS() rectfill(10,10,20,20,3) T("rectfill in",pget(15,15)==3) T("rectfill out",pget(21,21)==0) rectfill(30,30,25,25,4) T("rectfill swap",pget(27,27)==4) end)
G("gfx circ",function() RS() circ(64,64,10,2) T("circ edge",pget(74,64)==2 and pget(64,54)==2) T("circ hole",pget(64,64)==0) end)
G("gfx circfill",function() RS() circfill(64,64,10,3) T("circfill in",pget(64,64)==3 and pget(70,64)==3) T("circfill out",pget(64,76)==0) end)
G("gfx oval",function() RS() oval(20,20,40,30,5) T("oval edge",pget(30,20)==5 and pget(20,25)==5) T("oval hole",pget(30,25)==0) end)
G("gfx ovalfill",function() RS() ovalfill(20,20,40,30,5) T("ovalfill in",pget(30,25)==5) T("ovalfill out",pget(19,25)==0) end)
G("gfx camera",function() RS() camera(10,10) pset(10,10,7) camera() T("camera",pget(0,0)==7) end)
G("gfx clip",function() RS() clip(10,10,10,10) rectfill(0,0,127,127,6) clip() T("clip in",pget(15,15)==6) T("clip out",pget(5,5)==0 and pget(25,25)==0) end)
G("gfx pal",function() RS() pal(7,8) pset(1,1,7) pal() T("pal map",pget(1,1)==8) RS() pal(7,8,1) pal() T("pal screen",true) end)
G("gfx pal table",function() RS() pal({[0]=0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15},0) pal() T("pal table",true) end)
end
function M6()
G("gfx sget sset",function() sset(0,127,9) T("sset sget",sget(0,127)==9) sset(0,127,0) end)
G("gfx fget fset",function() T("fget init",fget(0)==3) T("fget bit",fget(0,0)==true and fget(0,2)==false) fset(0,7,true) T("fset bit",fget(0)==131) fset(0,3) T("fset val",fget(0)==3) end)
G("gfx spr",function() RS() sset(8,0,5) sset(9,0,0) sset(15,0,6) cls(2) spr(1,10,10) T("spr px",pget(10,10)==5) T("spr transp",pget(11,10)==2) T("spr x7",pget(17,10)==6) cls(2) spr(1,10,10,1,1,true) T("spr flipx",pget(10,10)==6 and pget(17,10)==5) cls(2) palt(0,false) spr(1,10,10) T("palt off",pget(11,10)==0) palt() T("palt reset",true) end)
G("gfx spr wh",function() RS() cls() spr(1,0,0,2,2) T("spr wh",true) end)
G("gfx sspr",function() RS() sset(8,0,5) sset(9,0,6) sset(8,1,6) cls() sspr(8,0,1,1,10,10,4,4) T("sspr scale",pget(10,10)==5 and pget(13,13)==5 and pget(14,14)==0) cls() sspr(8,0,2,1,20,20,4,2) T("sspr 2px",pget(20,20)==5 and pget(23,20)==6) cls() sspr(8,0,2,1,20,30,4,2,true) T("sspr flipx",pget(20,30)==6 and pget(23,30)==5) cls() sspr(8,0,1,2,40,20,2,4,false,true) T("sspr flipy",pget(40,20)==6 and pget(40,23)==5) end)
G("gfx map",function() RS() sset(8,0,5) mset(1,1,3) T("mset mget",mget(1,1)==3) mset(1,1,0) cls() map(0,0,0,0,1,1) T("map draw",pget(0,0)==5) end)
G("gfx tline",function() RS() for i=0,7 do sset(24+i,0,i+1) end mset(2,0,3) cls() tline(0,100,7,100,2,0,0.125,0) T("tline a",pget(0,100)==1) T("tline b",pget(3,100)==4 and pget(7,100)==8) mset(2,0,0) end)
G("gfx fillp",function() RS() cls() fillp(0x5a5a) rectfill(0,0,15,15,0x16) T("fillp lo",pget(0,0)==6) T("fillp hi",pget(1,0)==1) fillp() rectfill(0,0,15,15,7) T("fillp off",pget(1,0)==7) cls(3) fillp(0x5a5a+0.1) rectfill(0,0,15,15,7) T("fillp trans",pget(1,0)==3 and pget(0,0)==7) fillp() end)
G("gfx print",function() RS() cls() local r=print("abc",10,10,7) T("print ret",r==22) T("print draw",C(10,10,21,15,7)>0) cls() print("\fbx",10,10) T("print hexcol",C(10,10,13,15,11)>0) cls() cursor(30,40) print("x",7) T("cursor print",C(30,40,33,45,7)>0) end)
end
function M7()
G("sys time",function() local a=time() T("time num",type(a)=="number") T("t alias",type(t())=="number") end)
G("sys stat",function() T("stat0",type(stat(0))=="number") T("stat7",type(stat(7))=="number") T("stat8",type(stat(8))=="number") end)
G("sys btn",function() T("btn num",type(btn())=="number") T("btn 0",type(btn(0))=="boolean") T("btnp",type(btnp())=="number") end)
G("sys sfx",function() sfx(0) sfx(-1) T("sfx call",true) end)
G("sys music",function() music(0) music(-1) T("music call",true) end)
G("sys menuitem",function() menuitem(1,"x",function() end) T("menuitem",true) end)
G("sys printh",function() printh("hello") T("printh",true) end)
G("sys reset",function() reset() T("reset",true) end)
end
function _init() EX() M1() M2() M3() M4() M5() M6() M7() RS() printh("DONE pass "..np.." fail "..nf) end
function _update() if btnp(4) or btnp(5) then pg=3-pg end if btnp(3) and sc<#fl-14 then sc=sc+1 end if btnp(2) and sc>0 then sc=sc-1 end end
function _draw() cls() if pg==1 then print("API TEST  boot "..bc,0,0,7) print("pass "..np.."  fail "..nf,0,8,nf>0 and 8 or 11) for i=1,14 do local n=fl[i+sc] if n then print(n,0,14+i*7,8) end end print("up/dn scroll  A/B input",0,122,5) else print("INPUT TEST  A/B back",0,0,7) for i=0,5 do rectfill(8+i*18,40,22+i*18,54,btn(i) and 11 or 5) print(i,13+i*18,44,0) end print("btn "..btn(),0,70,7) end end
__gfx__
12345678000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__gff__
0300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
