pico-8 cartridge // http://www.pico-8.com
version 43
__lua__

for fn in all(split("line,rect,rectfill,map,clip,camera,print,poke")) do
	_ENV["_"..fn]=function(s)_ENV[fn](unpack(split(s)))end
end


glob={
	["true"]=true,
	["false"]=false
}

function mp(array,fn)
	local r={}
	for e in all(array) do
		add(r,fn(e))
	end
	return r
end

function fixval(v)
	if v=="" then
		return nil
	elseif type(v)=="string" and v[1]=="{" then
	 	return arraydata(sub(v,2,#v-1))
	elseif glob[v]~=nil then
		return glob[v]
	end
	return v
end

function arraydata(str)
	return mp(split(str,":"),fixval)
end

function data(str,globname)
	local lines=split(str,"\n")
	local props,d=split(deli(lines,1)),{}
	for l in all(lines) do
		local o,v={class=globname},split(l)
		for i=1,#v do
			o[props[i]]=fixval(v[i])
		end
		add(d,o)
		if o.name then
			d[o.name]=o
			if(globname)glob[globname.."."..o.name]=o
		end
	end
	return d
end


palgray=split"0,5,5,5,5,6,7,6,6,7,6,6,6,7,5"
palnormal=split"1,2,3,4,5,6,7,8,9,10,11,12,13,14,15"


sdist,vany=100,28


xclp,tclp,bclp=64/sdist,-vany/sdist,(83-vany)/sdist




function _init()
	cartdata("mot_chopper")

	
	?"\^!5f100123456789:;<=●😐"
	_poke"0x5f2e,1"
	
	
	models=loadmodels()
	
	

	data([[name,mdl,d,r
aa,{mdl.aa:mdl.aa2:5},{80:250:0x7fff},6
tank,{mdl.tank:mdl.tank2:mdl.tank3:3},{60:200:300:0x7fff},6
apc,{mdl.apc:mdl.apc2:mdl.apc3:3},{80:250:400:0x7fff},5
samlaunch,{mdl.samlaunch:mdl.samlaunch2:mdl.samlaunch3:9},{80:250:400:0x7fff},6
ship,{mdl.ship:mdl.ship2:mdl.ship3:13},{150:375:600:0x7fff},32
pad,{mdl.pad:mdl.padlo},{100:0x7fff},13
bridge,{mdl.bridgehi:mdl.bridge},{250:0x7fff},82
hq,{mdl.hq:mdl.hqlow},{175:0x7fff},22
building1,{mdl.building1:6},{650:0x7fff},12
building2,{mdl.building2},{0x7fff},15
building3,{mdl.building3:6},{600:0x7fff},8
camp,{mdl.camp:mdl.camplo:11},{350:600:0x7fff},19
outpost,{mdl.outpost:mdl.outpost2:mdl.outpost3:14},{250:450:720:0x7fff},27
rocket,{mdl.rocket:10},{100:0x7fff},1
missile,{mdl.missile:10},{200:0x7fff},1
chopper,{mdl.chopper:mdl.chopper2:mdl.chopper3:5},{90:220:350:0x7fff},12
shell,{7:6:13},{200:650:0xfff},0]],
"lod")

	
	
	data([[name,mode,duration,mdl,vel,r0,r1,peak
pock,1,90,5,,,,
lpock,1,450,5,,,,
sparks,2,10,10,0.25,,,
fball,1,20,10,,3,10,10
bfball,1,45,10,,20,30,20
debris,2,60,0,0.5,,,
bdebris,2,150,0,0.5,,,]],
"part")

	
	data([[name,parttyp,delay,ct,period,rndoffs
pock,part.pock,,,,
lpock,part.lpock,,,,
sparks,part.sparks,,5,,
fball,part.fball,,,,
bfball,part.bfball,,,,
fballs,part.fball,,4,6,4
sdebris,part.debris,,3,2,1
debris,part.debris,,8,2,2
bdebris,part.debris,,15,1,5]],
"expl")

	
	data([[name,mdl,player,propelled,seeking,duration,vel,range,turnrate,accel,friction,launchvelrnd,velrnd,explosion,dmg,r0,r1,flg
shell,lod.shell,true,false,false,100,20,,,,,0.2,,{expl.sparks:expl.pock},10,0.5,10,0b11
missile,lod.missile,true,true,true,270,0,,0.00125,0.2,0.001,,0.007,{expl.bfball:expl.debris},150,10,25,0b10
rocket,lod.rocket,true,true,false,155,1.5,,,0.7,0.003,,0.004,{expl.fball:expl.lpock:expl.sdebris},100,50,200,0b01
sam,lod.missile,false,true,true,400,0.1,3000,0.001,0.1,0.001,,,{expl.bfball},20,,,
sam2,lod.missile,false,true,true,400,1,8000,0.001,0.125,0.00075,,,{expl.bfball},40,,,
aashell,lod.shell,false,false,false,50,20,650,,,,0.2,,{expl.sparks},5,,,]],
"proj")

	weptyps=data([[name,ammo,burst,cool,uiwidth,ico,proj,sfx,offs
safety,0,0,0,20,57,,,{0:0:0}
cannon,900,15,3,19,58,proj.shell,3,{0:1:1.7}
missile,8,1,20,9,59,proj.missile,4,{3.5:1:0}
rocket,18,3,3,9,60,proj.rocket,5,{5:1:0}
counter,8,1,60,9,61,,6,{25:0:0}]],
"wep")

	
	data([[name,w,byroadw
camp,{0:0:0:0.2:0:0:0:0:0:0:0:0:0:0.1},{0:0:0.1:0.4}
outpost,{0:0:1:0.5},{}
aa,{0:0:0:0:0:0:0:0:0:0:0:0:0:1},{0:0:0:0:0.1}
vehicle,{0:0:0:0.2:2:0:0:0:0:0:0:0:0:0.1},{0:0:0.1:0.4:1}]],
"weight")

	unittyps=data([[name,desc,mdl,health,colr,explosion,proj,flg,lasertarget,load,loadrnd,reload,reloadrnd,genweight,genct,genr,angmask
tank,tANKS,lod.tank,100,5,{expl.fballs:expl.bdebris},proj.sam,0b10,true,8,7,20,20,weight.vehicle,1,3,0x0.ffff
apc,apcS,lod.apc,100,5,{expl.fballs:expl.bdebris},proj.sam,0b10,true,12,20,40,60,weight.vehicle,0,3,0x0.ffff
camp,cAMPS,lod.camp,100,20,{expl.fballs:expl.bdebris},proj.sam,0b01,false,12,8,30,30,weight.camp,1,2,0x0.ffff
outpost,oUTPOSTS,lod.outpost,120,20,{expl.fballs:expl.bdebris},proj.sam,0b01,false,8,8,20,20,weight.outpost,0,2,0x0.c000
samlaunch,samS,lod.samlaunch,100,5,{expl.fballs:expl.bdebris},proj.sam2,0b10,true,3,4,20,5,weight.vehicle,0,2,0x0.ffff
pad,aIRBASE,lod.pad,75,3,{expl.bdebris},,0b10,true,,,,,,,,0x0.ffff
hangar,hANGARS,mdl.hangar,30,10,{expl.fballs:expl.bdebris},,0b10,true,,,,,,,,0x0.ffff
hq,hq,lod.hq,300,15,{expl.fballs:expl.bdebris},proj.sam,0b10,true,12,8,30,30,,,,0x0.ffff
chopper,hELICOPTERS,lod.chopper,150,8,{expl.fballs:expl.bdebris},,0b10,true,,,,,,,,0x0.ffff
aa,aa gUNS,lod.aa,45,3,{expl.bdebris},proj.aashell,0b10,true,3,2,0.3,0,weight.aa,0,2,0x0.ffff
ship,sHIPS,lod.ship,200,10,{expl.fballs:expl.bdebris},,0b10,true,,,,,,,,0x0.ffff]],
"unit")

	missions=data([[unittyp,x,y,ct,gen,genweight,seed,basex,basey
unit.tank,85,38,4,4,weight.vehicle,321,71,45
unit.samlaunch,88,33,4,4,weight.vehicle,733,71,45
unit.ship,94,25,2,0,,313,71,17
unit.chopper,96,60,1,0,,64,69,56
unit.apc,107,37,3,0,,565,71,45
unit.aa,102,50,3,3,weight.aa,1234,71,45
unit.camp,105,36,5,5,weight.camp,536,71,45
unit.hq,106,3,1,0,,3954,71,17
unit.ship,112,21,2,0,,643,71,45
unit.hq,117,47,1,0,,775,71,45]])

	frame=0
	initmenu()
end

function initcommon()
	
	
	
	layers=data([[name,csize,vdist,cct,cells
sml,256,800,32,{}
med,512,1500,16,{}
big,1024,2500,8,{}
esml,256,800,32,{}
ebig,1024,2500,8,{}
solid,512,1500,16,{}]],
"lyr")
	vislayers,gamelayers,solidlayers=arraydata"lyr.sml:lyr.med:lyr.big",arraydata"lyr.esml:lyr.ebig",{layers.solid}
	for l in all(layers) do
		for z=1,l.cct do
			local row={}
			for x=1,l.cct do
				add(row,{})
			end
			add(l.cells,row)
		end  
	end  
	
	
	ssets=data([[name,w,layer,sprites
hill1,1,lyr.med,{}
hill2,2.5,lyr.big,{}
helibase,1,lyr.sml,{}
helibase2,1,lyr.sml,{}
hq,0.75,lyr.sml,{}
bridge,0,lyr.sml,{}
dock,1,lyr.sml,{}
apcconvoy,1,lyr.sml,{}]],
"sset")

	local sprites=data([[sset,mdl,pos,ang
sset.hill1,mdl.hill1
sset.hill2,mdl.hill2
sset.helibase,unit.pad
sset.helibase,unit.hangar,{-20:0:40}
sset.helibase,unit.hangar,{20:0:40}
sset.helibase,lod.building1,{50:0:10}
sset.helibase,lod.building3,{50:0:-10}
sset.helibase,unit.aa,{-50:0:-50},-0.625
sset.helibase2,unit.pad
sset.helibase2,unit.hangar,{-20:0:40}
sset.helibase2,unit.hangar,{20:0:40}
sset.helibase2,unit.chopper,{-30:0:-10},0.03
sset.helibase2,lod.building2,{50:0:10}
sset.helibase2,unit.aa,{-50:0:-50},-0.625
sset.helibase2,unit.aa,{50:0:-50},0.625
sset.hq,unit.hq
sset.hq,unit.samlaunch,{-30:0:-30}
sset.hq,unit.samlaunch,{30:0:-30}
sset.hq,unit.samlaunch,{-30:0:30}
sset.hq,unit.samlaunch,{30:0:30}
sset.bridge,lod.bridge,{-8:0:0}
sset.dock,unit.ship,{-10:0:20}
sset.dock,unit.ship,{-54:0:20},0.5
sset.dock,unit.aa,{26:0:10},0.5
sset.apcconvoy,unit.apc,{8:0:-40}
sset.apcconvoy,unit.apc,{8:0:0}
sset.apcconvoy,unit.apc,{8:0:40}]])
	for s in all(sprites) do
		add(s.sset.sprites,s)
	end

	ssettiles=data([[name,sset,replace,ang
79,sset.hill1,125
95,sset.hill1,125
111,sset.hill2,125
127,sset.hill2,125,0.25
78,sset.helibase,77
110,sset.helibase2,77
94,sset.hq,77
120,sset.bridge,120
121,sset.bridge,121,-0.25
112,sset.dock,116
113,sset.dock,117,0.25
114,sset.dock,118,0.5
115,sset.dock,119,0.75
82,sset.apcconvoy,83,0.5
98,sset.apcconvoy,99,0.25]])

	placespritesets()
end

function initmission()

	_rectfill"30,30,95,47,0"
	_print"pLEASE wAIT...,36,36,7"
	flip()

	initcommon()

	
	local r=rnd(0x7fff.ffff)
	srand(1338)
	generatebuildings()
	srand(mission.seed)
	generatemission()
	generateunits() 
	srand(r)
	
	
	p_m=translate(maptoworldvec(mission.basex+0.5,mission.basey+0.5))	
	p_v,p_c,p_mph,p_w,p_f,p_health=split"0,0,0",0,0,1,0,100
	p_wepslots=mp(weptyps,function(typ)
		return {typ=typ,ammo=typ.ammo,cool=0,q=0}
	end)

	
	parts,projs,cntrs={},{},{}

	
	frame,needredraw,potactiveunits=0,true,{}

	
	sfx(0,2)

	menuitem(1, "qUIT TO mENU", function()missionresult=nil initmenu()end)
	menuitem(2, "rESTART mISSION", initmission)
end

function _update()
	frame+=1
	if mode=="menu" then updatemenu()
	else updategame()
	end
end

function initmenu()
	initcommon()
	spawnunit(unittyps.chopper,true,split"960,0,2368",-0.05)

	mode,menuy,frame="menu",0,0

	
	sfx(-1,-2)

	menuitem(1)
	menuitem(2, "rESET cAREER", function()dset(0,0) run() end)
end

function updatemenu()
	if(btnp()&12~=0)menuy=1-menuy
	if btnp()&48~=0 then
		training=menuy==1
		mission=missions[dget(0)+1]
		initmission()	
		mode="game"
	end
end

function _draw()
	if mode=="menu" then drawmenu()
	else drawgame()
	end
end

function drawmenu()
	print"\^cc"

	
	local c=m_times(translate(960,-3,2368),m_times(euler(-0.04,frame*0.001),translate(0,0,-20)))
	
	
	local v,pos=m_cheapinverse(c),m_column(c,4)

	_rectfill"0,83,127,127,14"
	renderground(c)
	renderscene(v,pos)
	print"\f6\^j4rtRAINING\^ji4-MOT\^t\^j91\|h\-h\f0cOMBAT cHOPPER\^j91\f3cOMBAT cHOPPER"
	print(dget(0)==0 and "\f6\^j4osTART cAREER" or "\f6\^j4ocONTINUE cAREER")
	spr(14,100,96+menuy*12,2,1)
	print(missionresult or "",128-(frame%500),122,15)
end

function drawgame()

	
	local c=m_times(
		p_m,
		translate(0,-1,1.8))
	
	
	local v,pos=m_cheapinverse(c),m_column(c,4)

	
	_clip"0,0,128,83"
	_rectfill"0,0,128,82,12"
	renderground(c)
	renderscene(v,pos)
	renderhud(v,pos)	
	rendercockpit()
	
	
	
	
	
	
	
end



function loadmodels()
	
	local dst=0x8000
	for src=0x1000+7*128,0x3000-128,128 do
		memcpy(dst,src,64)
		dst+=64
	end
	memcpy(dst,0x3420,0xee0)

	local mdls={} 
	msrc=0x8000
	while peek(msrc)>0 do
		local mdl=loadmodel()
		mdls[mdl.name]=mdl
		glob["mdl."..mdl.name]=mdl
	end 

	return mdls
end

function loadmodel()
	local len=peek(msrc)msrc+=1
	
	
	local name=""
	for i=1,len do
		name..=chr(peek(msrc))msrc+=1
	end
	
	
	local r=peek2(msrc)msrc+=2
	local scale=r/127
	
	
	local ct=peek(msrc)msrc+=1
	local v={}
	for i=1,ct do
		local vert={}
		for c=1,3 do
			vert[c]=(peek(msrc)-128)*scale msrc+=1
		end
		add(v,vert)
	end
	
	
	local bsp=loadbspnode()
	
	return {
		name=name,
		v=v,
		bsp=bsp,
		r=r
	}
end

function loadbspnode()

	
	local fl=peek(msrc)msrc+=1

	local bsp={
		n={},
		f={}
	}
	
	
	bsp.i=peek(msrc)msrc+=1
	
	
	for i=1,3 do
		bsp.n[i]=(peek(msrc)-128)/127 msrc+=1
	end
	bsp.n=v_normalised(bsp.n)
	
	
	for i=1,fl&63 do
		add(bsp.f,loadface())
	end
	
	
	if (fl&64)==64 then
		bsp.fr=loadbspnode()
	end
	if (fl&128)==128 then
		bsp.bk=loadbspnode()
	end
	
	return bsp 
end

function loadface()
	
	local fl=peek(msrc)msrc+=1
	
	local f={
		col=fl&15,
		side=(fl>>4)&3,
		i={}
	}
	
	
	local ct=peek(msrc)msrc+=1
	for i=1,ct do
		add(f.i,peek(msrc))msrc+=1
	end
	
	return f
end














function lerp(a,b,f)
	return a*(1-f)+b*f
end

zerostr="00000000"
function pad0(n,l)
	local s=tostr(n\1)
	return sub(zerostr,1,l-#s)..s
end

function rndvec(f)
	f=f or 1
	return {rnd(f*2)-f,rnd(f*2)-f,rnd(f*2)-f}
end

function findnearitems(pos,layers,r)
	local items={}
	for layer in all(layers) do
		
		local lr=r or layer.vdist
		local x0,z0=getcellidx(layer,{pos[1]-lr,0,pos[3]-lr})
		local x1,z1=getcellidx(layer,{pos[1]+lr,0,pos[3]+lr})
		for z=z0,z1 do
			for x=x0,x1 do
				for i in all(layer.cells[z][x]) do
					local ipos=i.pos or getspritepos(i)
					if v_len(v_minus(ipos,pos))<lr then
						add(items,i)
					end
				end
			end
		end  
	end
	return items
end

function linetest(p0,p1)
	
	local half=v_times(v_minus(p1,p0),0.5)	
	local items=findnearitems(v_plus(p0,half),solidlayers,v_len(half)+350)
	for item in all(items) do
		local clipresult=cliplinesprite(item,p0,p1)
		if(clipresult)return clipresult
	end
end





function v_plus(a,b)
	return {a[1]+b[1],a[2]+b[2],a[3]+b[3]}
end

function v_minus(a,b)
	return {a[1]-b[1],a[2]-b[2],a[3]-b[3]}
end

function v_times(v,f)
	return {v[1]*f,v[2]*f,v[3]*f}
end

function v_dot(a,b)
	return a[1]*b[1]+a[2]*b[2]+a[3]*b[3]
end

function v_cross(a,b)
	return {
		a[2]*b[3]-a[3]*b[2],
		a[3]*b[1]-a[1]*b[3],
		a[1]*b[2]-a[2]*b[1]
	}
end

function v_len(v)
	local x,y,z=unpack(v)
	local d=abs(x)+abs(y)+abs(z)
	x/=d y/=d z/=d
	return sqrt(x*x+y*y+z*z)*d
end

function v_normalised(v)
	return v_times(v,1/v_len(v))
end



function m_times(a,b)
	local r={}
	for y=1,3 do
		for x=0,2 do   
			r[x*3+y]=a[  y]*b[x*3+1]
			        +a[3+y]*b[x*3+2]
			        +a[6+y]*b[x*3+3]
		end
		r[9+y]=a[  y]*b[10]
		      +a[3+y]*b[11]
		      +a[6+y]*b[12]
		      +a[9+y]
	end
	return r
end

function m_transformvec(m,v)
	local x,y,z=unpack(v)
	return {
		m[1]*x+m[4]*y+m[7]*z,
		m[2]*x+m[5]*y+m[8]*z,
		m[3]*x+m[6]*y+m[9]*z
	}
end

function m_transformpt(m,p)
	local x,y,z=unpack(p)
	return {
		m[1]*x+m[4]*y+m[7]*z+m[10],
		m[2]*x+m[5]*y+m[8]*z+m[11],
		m[3]*x+m[6]*y+m[9]*z+m[12]
	}
end

function m_transposed(m)
	return {
		m[1],m[4],m[7],
		m[2],m[5],m[8],
		m[3],m[6],m[9],
		0,0,0 
	}
end

function m_cheapinverse(m)
	
	
	local t=m_column(m,4)
	m=m_transposed(m)	
	t=v_times(m_transformvec(m,t),-1)
	m_column(m,4,t)
	return m
end  
	
function m_fixup(m)
	
	
	
	local x,y,z=m_column(m,1),m_column(m,2),m_column(m,3)
	y=v_normalised(y)
	x=v_normalised(v_cross(y,z))
	z=v_normalised(v_cross(x,y))
	return basis(x,y,z,{m[10],m[11],m[12]})
end

function m_column(m,i,v)
	i=i*3-2
	if v then
		m[i],m[i+1],m[i+2]=unpack(v)
	else
		return {m[i],m[i+1],m[i+2]}
	end
end 



function translate(x,y,z)
	if(type(x)=="table")return translate(unpack(x))
	return {
		1,0,0,
		0,1,0,
		0,0,1,
		x,y,z
	}
end

function rotx(ang)
	local s,c=sin(ang),cos(ang)
	return {
		1,0,0,
		0,c,-s,
		0,s,c,
		0,0,0
	}
end

function roty(ang)
	local s,c=sin(ang),cos(ang)
	return {
		c,0,-s,
		0,1,0,
		s,0,c,
		0,0,0
	}
end

function rotz(ang)
	local s,c=sin(ang),cos(ang)
	return {
		c,-s,0,
		s,c,0,
		0,0,1,
		0,0,0
	}
end

function euler(x,y,z)
	return m_times(
		roty(y),
		m_times(
			rotx(x),
			rotz(z)))
end

function basis(x,y,z,t)
	t=t or split"0,0,0"
	local m=translate(t)
	m_column(m,1,x)
	m_column(m,2,y)
	m_column(m,3,z)
	return m
end

function lookdir(p,dir)
	local z=v_normalised(dir)
	local x=v_normalised(v_cross({0,1,0},z))
	local y=v_cross(z,x)
	return basis(x,y,z,p)
end

function lookat(p,targ)
	return lookdir(p,v_minus(targ,p))
end




function renderscene(v,campos)	

	
	local sprites={}
	local nearsprites=findnearitems(campos,vislayers)
	for s in all(nearsprites) do
					
		
		s.x=m_transformpt(v,getspritepos(s))
					
		
		local r,vis=type(s.mdl)~="number" and s.mdl.r or 0
		if s.x[3]>-r then
			vis=true
			for vp in all(viewplanes) do
				if(v_dot(vp,s.x)<=-r)vis=false
			end
		end
		
		
		if vis then
			local j=#sprites+1
			while j>1 and sprites[j-1].x[3]<s.x[3] do
				j-=1
			end   	
			add(sprites,s,j)
		end
	end
	
	
	for s in all(sprites) do
		
		local m=getspritematrix(s)
			
		
		local mv=m_times(v,m)
		
		
		local mdl=resolvespritemodel(s)
		
		
		if type(mdl)=="number" then
			
			
			local p=project(s.x)
			if p then
				if s.rad then 
					circfill(p[1],p[2],p[3]*s.rad,mdl)
				else
					pset(p[1],p[2],mdl)
				end
			end
		else
			
			rendermodel(mdl,mv)   
		end
	end
end

function renderhud(v,pos)

 
 local e,tx,ty=v[6]*sdist,unpack(v_normalised({v[5],-v[4],0}))
 local x,y=64+e*ty,vany-e*tx
 for i=1,2 do
	 line(x-tx*25,y-ty*25,x-tx*15,y-ty*15,7)
	 tx,ty=-tx,-ty
	end

	
	if p_targ then
		
		local xfm=m_transformpt(v,p_targ.pos)
		local p=project(xfm,false)
		if p then
			local x,y=unpack(p)
			rect(x-5,y-5,x+5,y+5,p_targ.isfriendly and 13 or 8)
		end
	end

	_line"58,28,60,28,7"
	_line"67,28,69,28,7"
	
	
end

function project(p,force)
	local x,y,z=unpack(p)
	
	
	local xlim,tlim,blim=z*xclp,z*tclp,z*bclp
	if(not force and (abs(x)>=xlim or y<=tlim or y>=blim))return false
	
	
	local scale=sdist/z
	return {x*scale+64,y*scale+vany,scale}
end

function rendermodel(mdl,mv)
 g_mdl=mdl

	
	local xfrm={}
	for v in all(mdl.v) do
		local pt=m_transformpt(mv,v)
		local p=project(pt)
		add(xfrm,{pt=pt,p=p})
	end
	
	
	renderbsp(mdl.bsp,xfrm,mv)
end







viewplanes=mp(split("0.8398,0,0.5429 -0.8398,0,0.5429 0,0.9623,0.2722 0,-0.8742,0.4857"," "),split)

function getprojected(v)
	return v.p or project(v.pt,true)
end

function renderpoly(verts)

	
	
	local allvis=true
	for v in all(verts) do
		if(not v.p)allvis=false
	end

	if not allvis then
		for plane in all(viewplanes) do
			verts=clippoly(verts,plane)
  			if(#verts<3)return
		end
	end
	
	local ssv=mp(verts,getprojected)

	
	local ty,ti=ssv[1][2],1
	for i=2,#ssv do
		if ssv[i][2]<ty then
			ti,ty=i,ssv[i][2]
		end
	end 

	
	local ln,rn,y0=ti,ti,max(0,ceil(ty))
	local l1,r1=ssv[ti],ssv[ti]
	local li,ri,l0,r0,lxd,rxd,lx,rx
	for i=2,#ssv do
		
		
		
		
		
		local goleft=l1[2]<r1[2]
		if i==2 or goleft then
			li,l0=ln,l1																					

			ln=li%#ssv+1 																			
			l1=ssv[ln]   																			
			lxd=(l1[1]-l0[1])/(l1[2]-l0[2]) 
			lx=l0[1]+lxd*(y0-l0[2])									
		end
		if i==2 or not goleft then
			ri,r0=rn,r1

			rn=(ri-2)%#ssv+1
			r1=ssv[rn]
			rxd=(r1[1]-r0[1])/(r1[2]-r0[2])
			rx=r0[1]+rxd*(y0-r0[2])
		end  
		local y1=min(min(l1[2],r1[2]),83)
		
		while y0<y1 do
			rectfill(lx,y0,rx,y0)
			lx+=lxd rx+=rxd y0+=1
		end
	end
end


tolerance=0.001

function clippoly(verts,n)
	
	
	
	local dps,needclip={},false
	for v in all(verts) do
		local dp=v_dot(v.pt,n)
		if(dp<0)needclip=true
		add(dps,dp)
	end
	
	if(not needclip)return verts
	
	
	local clippedverts={}
	local pdp=dps[#dps]
	local pv=verts[#verts]
	
	for i,v in ipairs(verts) do
		dp=dps[i]

		
		if pdp> tolerance and dp<-tolerance
		or pdp<-tolerance and dp> tolerance then
			
			local d=-pdp/(dp-pdp)		   
			local x=v_plus(pv.pt,v_times(v_minus(v.pt,pv.pt),d))
			local p=project(x,true)
			add(clippedverts,{pt=x,p=p})
		end
		
		
		if(dp>=-tolerance)add(clippedverts,v)
		
		
		pdp,pv=dp,v
	end
	
	return clippedverts
end

colred,colora,colgre={8,2},{9,4},{11,3}
compassv=mp(split("0,0,2 0,0,-2 -2,0,0 2,0,0"," "),split)

function rendercockpit()

	
	camera()
	clip() 
	palt(0,false)
	palt(15,true)

	_rect"27,6,100,72,5"
	_rect"28,5,99,72,6"
	_line"27,6,11,0,5"
	_line"100,6,116,0,5"
	_line"28,6,12,0,6"
	_line"99,6,115,0,6"
	
	if needredraw then
		_map"0,32,-4,72,17,7"
		needredraw=false
	else
		_map"0,32,-4,72,17,2"
		_map"1,34,4,88,3,5"
		_map"13,34,100,88,3,5"
	end

	palt()
	
	
	_rectfill"13,73,114,77,1"
	rectfill(mid(p_health,0,100)+14,73,114,77,8)
	local s=training and "training"
		or missionct<=0 and "rETURN TO bASE "..(mission.basex-64)..","..mission.basey
		or "dESTROY "..mission.unittyp.desc.." "..(mission.x-64)..","..mission.y
	print(s,64-#s*2,73,12)

	
	camera()
	_rectfill"0,90,4,125,0"
	_rect"0,90,4,125,1"
	for y=0,p_c\(1/32),1 do
		local i=y%2+1
		rect(1,124-y,3,124-y,
						y>16 and colgre[i]
			or y>10 and colora[i]
			or          colred[i])
	end
	
	
	local hf=(-p_m[11]-1.8) 
	             *3.28084   
	local t,h=hf/1000%1,hf/100%1 
	_camera"-111,-90"
	printgauge(hf)
	needle(h,7,6)
	needle(t,5)
	
	
	local vsms=-p_v[2]*30  		
	local vsfm=vsms*196.85      
	local vstfm=max(vsfm/1000,-3.5)       
	local vs=vstfm/7.5
	_camera"-111,-114"
	printgauge(vsfm)
	needle(vs-0.25,7)
	
	
	local s=p_mph/200
	_camera"-16,-90"
	printgauge(p_mph,true)
	needle(s,7)
	
	
	_camera"-30,-80"
	_rect"-1,-1,32,32,1"
	_clip"30,80,32,32"
	local px,pz=worldtomap(p_m[10],p_m[12])
	local mx,mz=px-15.625,pz-15.625
	for y=0,31 do
		tline(0,y,31,y,mx,mz,1,0)
		mz+=1
	end

	
	pset(16+mission.basex-px,16+mission.basey-pz,9)
	pset(16+mission.x-px,16+mission.y-pz,8)

	
	pset(16,15,7)	
	
	
	local cv=mp(compassv,function(v)return m_transformvec(p_m,v)end)
	local cf=cv[1]
	for i=2,4 do
		local cp=cv[i]
		line(cf[1]+28.5,-cf[3]+28.5,cp[1]+28.5,-cp[3]+28.5,7)
	end

	
	print(pad0(px\1-64,2),1,26)
	print(pad0(pz\1,2),10,26)
	
	
	camera()
	clip()
	color(p_targ and 14 or 0)
	_rectfill"66,80,97,111"
	_rect"65,79,98,112,1"
	if p_targ then
		local pos=m_column(p_m,4)
		
		
		local l=lookat(pos,p_targ.pos)

		
		local lv=m_cheapinverse(l)
		local lm=m_times(getspritematrix(p_targ.sprite),translate(0,1,0))
		local lmv=m_times(lv,lm)

		
		local mdl=p_targ.sprite.mdl
		if(mdl.d)mdl=mdl.mdl[1]

		
		local targzoom,zoom=min(lmv[12]\(mdl.r*6),32),1
		while zoom<targzoom do
			zoom<<=1
		end

		
		_clip"66,80,32,32"
		camera(-18+rnd(1.05)-0.025,vany-96+rnd(1.05)-0.025)
		pal(palgray)
		local savesdist=sdist
		sdist*=zoom
		rendermodel(mdl,lmv)
		sdist=savesdist
		pal(palnormal,0)
		camera()
		for i=1,rnd(5) do
			local x,y=71+rnd(22),85+rnd(22)
			local p=pget(x,y)
			x+=rnd(4)-2
			y+=rnd(3)-1
			rect(x-3,y,x+3,y,p)
		end
		
		
		color(p_targ.isfriendly and 5 or 2)
		local met=v_len(m_column(lmv,4))
		local mi10=met*0.0062\1
		print((mi10\10).."."..(mi10%10).."MI",67,81)
		local txt=zoom.."X"  
		print(txt,98-4*#txt,106)
		print(p_targ.isfriendly and "f" or "e",67,106)
	else
		_print"nO,78,90,5"
		_print"tARGET,70,96,5"
	end

	
	_camera"-29,-114"
	clip()
	palt(15,true)
	local x=0
	for i,w in ipairs(p_wepslots) do
		local bc,fc,typ=1,13,w.typ
		if p_w==i then
			bc,fc=8,2
			if(i==1)bc,fc=3,11
			if(btn(❎))bc,fc=10,9
		end
		if(w.f)bc,fc=7,6
		pal(7,7)
		rectfill(x,0,x+typ.uiwidth-1,12,bc)
		pal(7,fc)
		spr(w.typ.ico,x+typ.uiwidth/2-2,w.typ==weptyps.safety and 4 or 1)
		local txt=tostr(w.ammo)
		if(w.typ~=weptyps.safety)print(txt,x+1+typ.uiwidth/2-#txt*2,7,fc)
		x+=typ.uiwidth+1
	end
	pal(palnormal,0)
	palt()

	
	camera()
	spr(irwarning and 6 or 5,8,110)
	spr(samwarning and frame%12<6 and 6 or 5,18,110)
end

function needle(a,l,c)
	line(0,0,sin(a)*-l,cos(a)*-l,c or 7)
end

function printgauge(v,nothousand)
	color(v>=0 and 9 or 8)
	if(not nothousand)print(abs(v)\1000,-1,-7)
	print(pad0(abs(v)%1000,3),-5,1)
end

function renderground(c)

	
	
	
	poke4(0x5f38,0x40.4040)
	
	
	
	local p=v_times(m_column(c,4),1/128)

	
	local h=abs(c[5])>abs(c[2]) 
	local g=h and -c[2]/c[5] or -c[5]/c[2]
	
	
	local l0,l1=0,h and 83 or 128
	local sk=g*(h and 128 or 83)
	if sk>0 then	l0-=sk
	else         l1-=sk
	end

	
	
	local r=m_transformvec(c,h and {-64,l0-vany,sdist} or {l0-64,-vany,sdist})
	local dr=m_column(c,h and 2 or 1)

	
	local md=m_transformvec(c,h and {1,g,0} or {g,1,0})
		
	
	local x0,y0,x1,y1
	for l=l0,l1-1 do
		if r[2]>0 then  
			if h then x0,y0,x1,y1=0,l,128,l+sk
			else      x0,y0,x1,y1=l,0,l+sk,83
			end
			if r[2]>3 then

				
				
				local f=-p[2]/r[2]
				tline(
					x0,y0,x1,y1,
					p[1]+r[1]*f,-p[3]-r[3]*f,
					md[1]*f,-md[3]*f)
			else
			
				
				line(x0,y0,x1,y1,4) 
			end
		end

		
		r=v_plus(r,dr)
	end
end

function getspritematrix(s)
	if(s.m)return s.m
	local m=translate(s.pos)
	if(s.ang)m=m_times(m,roty(s.ang))
	return m
end

function resolvespritemodel(s,d)
	local mdl=s.mdl
	if type(mdl)~="number" and mdl.class=="lod" then
		
		for i=1,#mdl.d do
			if((d or s.x[3])<mdl.d[i])return mdl.mdl[i]
		end
	end
	return mdl
end



function renderbsp(bsp,xfrm,mv)

	
	
	local pt,n=xfrm[bsp.i].pt,m_transformvec(mv,bsp.n)
	local dp=v_dot(pt,n)
	local side=dp<0 and 1 or 2 
	
	
	local child
	if side==1 then child=bsp.bk else child=bsp.fr end
	if(child)renderbsp(child,xfrm,mv)

	
	for f in all(bsp.f) do
		local mask=f.side&side
		if mask~=0 then
			local verts=mp(f.i,function(i)return xfrm[i] end)
			color(f.col)
			renderpoly(verts)
		end
	end 
	
	
	if side==1 then child=bsp.fr else child=bsp.bk end
	if(child)renderbsp(child,xfrm,mv)	
end

function cliplinebsp(pbsp,side,verts,p0,p1,n0)
	local bsp=side and pbsp.bk or pbsp.fr

	
	if(not bsp) return side and n0 and {p=p0,n=n0}
 
	
	local pt=verts[bsp.i]
	local d0,d1=v_dot(v_minus(p0,pt),bsp.n),v_dot(v_minus(p1,pt),bsp.n)
	
	
	if(sgn(d0)==sgn(d1))return cliplinebsp(bsp,d0<0,verts,p0,p1,n0)
	
	
	local f=d0/(d0-d1)
	local i=v_plus(v_times(p0,1-f),v_times(p1,f))
	
	
	return cliplinebsp(bsp,d0<0,verts,p0,i,n0) or cliplinebsp(bsp,d1<0,verts,i,p1,bsp.n)
end

function linecircletest(p0,p1,pos,r)
	local delta=v_minus(p1,p0)
	local dir=v_normalised(delta)
	local d=v_dot(dir,v_minus(pos,p0))
	local nearest=v_plus(p0,v_times(dir,d))
	return v_len(v_minus(pos,nearest))<=r and d/v_len(delta)
end

function cliplinesprite(s,p0,p1)
	
	if (not linecircletest(p0,p1,getspritepos(s),s.mdl.r))return;

	
	local m=getspritematrix(s)
	local mi=m_cheapinverse(m)
	p0,p1=m_transformpt(mi,p0),m_transformpt(mi,p1)
	local r=cliplinebsp({bk=s.mdl.bsp},true,s.mdl.v,p0,p1)
 
	
	return r and {n=m_transformvec(m,r.n),p=m_transformpt(m,r.p)}
end



xis,yis,zis=0,0,0
heliairfriction,wreckairfriction=split"0.005,0.0875,0.0005",split"0.005,0.005,0.005"

function updategame()
	samwarning,irwarning=false,false
	updateplayer()
	updateunits()
	updateprojs()
	updatecntrs()
	updateparts()

	
	if(training)p_health=100

	
	missionresult=nil
	if p_m[11]>-2 and not training then
		if p_health<=0 then 
			missionresult="kia"
		elseif p_landed and missionct<=0 then 
			missionresult="sUCCESS"
		elseif p_health<20 then
			missionresult="cRASHED"
		end
	end
	if missionresult then 
		missionctr-=1
		if missionctr<=0 then
			if missionresult=="sUCCESS" then
				dset(0,(dget(0)+1)%#missions)
				if(dget(0)==0)missionresult..="      tOUR cOMPLETE!"
			end
			missionresult="mISSION rESULT: "..missionresult
			initmenu()
		end
	else
		missionctr=150
	end

	
	local alertsfx=samwarning and 2 or irwarning and 1 or -1
	if alertsfx~=prevalertsfx then
		sfx(alertsfx,3)
		prevalertsfx=alertsfx
	end
	
	
	poke(12867,12.5-p_c*5)
end

function applyairfriction(v,peraxisfriction)
	for axis=1,3 do
		local f=v[axis]^2*peraxisfriction[axis]
		if abs(v[axis])<f then
			v[axis]=0
		else
			v[axis]-=sgn(v[axis])*f
		end
	end  
end

function updateplayer()
	local w2p=m_cheapinverse(p_m)
	updatehelicopter(w2p)
	updateweapons(w2p)
	
	if p_landed and p_health>0 and p_c==0 then
		
		p_health=100
		for i,weptyp in ipairs(weptyps) do
			p_wepslots[i].ammo = weptyp.ammo
		end
	end
end

function updatehelicopter(w2p)
	
	local g=0.01 
	local h=-p_m[11]-1.8
	p_v[2]+=g
	
	
	local v=m_transformvec(w2p,p_v)
	
	
	local mps=v[3]*30
	p_mph=mps*3.6*0.621371
	
	
	local xi,yi,zi,ci=0,0,0,0

	if p_health>=0 then
		if btn(🅾️) then
		
			
			if(btn(⬆️))ci+=2
			if(btn(⬇️))ci-=2
			
			
			if(btn(➡️))yi-=1
			if(btn(⬅️))yi+=1
			
		elseif not btn(❎) then

			
			if(btn(⬆️))xi-=1
			if(btn(⬇️))xi+=1
			
			
			if(btn(⬅️))zi-=1
			if(btn(➡️))zi+=1			
		end

		
		
		
		if(btn(⬆️,1))ci+=2
		if(btn(⬇️,1))ci-=2
		
		
		if(btn(➡️,1))yi-=1
		if(btn(⬅️,1))yi+=1 

		p_c=mid(p_c+ci*0.005,0,1)
		yi=mid(yi,-1,1)
		
		
		xis=lerp(xis,xi,0.1)
		yis=lerp(yis,yi,0.1)
		zis=lerp(zis,zi,0.1) 
	end

	
	local lift=g*lerp(1.225/0.660,1,h/6000)
	
	
	if(h<5)lift*=lerp(1.5,1,h/5) 
	
	
	lift*=p_c

	if(p_health<0 or rnd(100)>p_health+35)lift=0

	
	v[2]-=lift
	
	
	applyairfriction(v,p_health>=0 and heliairfriction or wreckairfriction)
	
	
	p_v=m_transformvec(p_m,v)
	
	
	if p_m[11]<-1.81 then
		local r=euler(
			xis*0.003,
			yis*0.004,
			zis*0.003) 
		p_m=m_times(p_m,r)
	end

	
	local r=roty(-0.015*v[1]*abs(v[1]))
	p_m=m_times(p_m,r)
	
	
	
	local p0=m_column(p_m,4) p0[2]+=1.8
	local p1,hit=v_plus(p0,p_v)
	p_ongnd,p_landed=false,false
	if p1[2]>0 then
		
		p1[2]=0
		hit,p_ongnd={p=p1,n=split"0,-1,0"},true
	else
		
		hit=linetest(p0,p1)
	end

	if hit then
		local dp=-v_dot(p_v,hit.n)

		
		local dmg=max(dp-0.15,0)*200
		if(dmg>20)sfx(7)
		p_health-=dmg

		
		if p_ongnd then
			p_v[2]=0
			p1=hit.p

			
			local s=v_len(p_v)
			if s<0.2 then
				p_v=split"0,0,0"
			else
				local dir=v_normalised(p_v)
				p_v=v_times(dir,s-0.2)
			end

			
			for i in all(findnearitems(p1,gamelayers,12)) do
				if(i.typ==unittyps.pad and i.isfriendly)p_landed=true
			end
		else
			p_v=v_plus(p_v,v_times(hit.n,dp))
			p1=v_plus(hit.p,v_times(hit.n,0.01))	
		end

		
		local y=v_plus(m_column(p_m,2),v_times(hit.n,-0.5))
		m_column(p_m,2,y)
	end

	
	p1[2]-=1.8
	m_column(p_m,4,p1)
	
	
	p_m=m_fixup(p_m)

	
	for i=10,12,2 do
		p_m[i]=mid(p_m[i],0x1,0x1fff)
	end
end

function updateweapons(w2p)
	
	local ppos=m_column(p_m,4)
	local vdist=min(-ppos[2]*10,layers.ebig.vdist)
	local ents=findnearitems(ppos,gamelayers,vdist)

	
	for e in all(ents) do
		if not project(m_transformpt(w2p,e.pos)) then 	
			del(ents,e)
		end
	end

	
	local targi,delta
	if p_targ then
		for i,e in ipairs(ents) do
			if(e==p_targ)targi=i,e
		end
		
		if(not targi or linetest(ppos,p_targ.pos))p_targ=nil
	end
	
	if(not p_targ)delta=1
	if btn(❎) then
		p_f+=1
		
		if(btnp(⬆️))delta=1 p_f=100
		if(btnp(⬇️))delta=-1 p_f=100
		if(btnp(➡️))p_w+=1 p_f=100
		if(btnp(⬅️))p_w-=1 p_f=100
		p_w=mid(p_w,1,#p_wepslots)
	else
		
		if p_f>0 and p_f<=7 then
			local w=p_wepslots[p_w]
			
			
			local q=w.typ.burst
			if q>1 then w.q=q
			else        w.q+=q
			end
			w.q=min(w.q,w.ammo)
		end
		p_f=0
	end

	
	if delta and #ents>0 then
		p_targ,targi=nil,targi or 1
		local prvi=targi
		repeat
			targi=(targi+delta-1)%#ents+1
			if (not linetest(ppos,ents[targi].pos))p_targ=ents[targi]
		until p_targ or targi==prvi
	end
	
	
	for w in all(p_wepslots) do
		w.f,offs,typ=false,w.typ.offs,w.typ
		if w.q>0 and w.cool==0 then		
			if(typ.proj)spawnproj(typ.proj,m_times(p_m,translate(offs)))
			if(typ.sfx)sfx(typ.sfx)
			w.q-=1
			w.ammo-=1
			w.cool=typ.cool
			w.f=true
			if(w.ammo%typ.burst==0)offs[1]=-offs[1]
			if typ.name=="counter" then
				for f=-1,1,2 do
					add(cntrs,{
						pos=m_transformpt(p_m,v_times(offs,f)),
						timer=300
					})
				end
			end			
		end
		if(w.cool>0)w.cool-=1
		if typ.name=="cannon" then
			if(w.q==0)p_cantarg=p_targ
			if p_targ and p_targ==p_cantarg then
				p_candir=v_normalised(v_minus(p_targ.pos,m_transformpt(p_m,offs)))
			elseif w.q==0 then   		
				p_candir=m_column(p_m,3)
			end
		end
	end
end

function updateunits()

	
	local ppos=m_column(p_m, 4)
	local vdist=min(-ppos[2]*10+100,layers.ebig.vdist)
	local units=findnearitems(ppos, gamelayers, vdist)

	
	
	for unit in all(units) do
		if not unit.isfriendly and unit.typ.proj and unit.activateaccum==0 then
			add(potactiveunits, unit)
		end
	end

	local losframe,losunit=frame
	for unit in all(potactiveunits) do
		if(unit.losframe<losframe)losunit=unit losframe=unit.losframe

		
		local offs=v_minus(unit.pos,ppos)		
		offs[2]=0
		local pdist=v_len(offs)
		local haslos=pdist<vdist and unit.haslos

		
		if unit.isactive then
			if pdist<unit.typ.proj.range then
				updateactiveunit(unit,ppos,haslos)
			end
			if(haslos)unit.activateaccum=120
		end

		
		
		unit.activateaccum+=haslos and 1 or -0.5
		if(unit.activateaccum>=150)unit.isactive=true
		if unit.activateaccum<=0 then
			unit.activateaccum=0
			unit.isactive=false
			del(potactiveunits,unit)
		end
	end

	
	if(losunit)losunit.haslos=not linetest(ppos,losunit.pos) losunit.losframe=frame
end

function updateactiveunit(unit,ppos,haslos)

	
	if (not unit.typ.proj.seeking)unit.sprite.ang=atan2(ppos[3]-unit.pos[3],ppos[1]-unit.pos[1])

	
	unit.cool=max(unit.cool-1/30,haslos and 0 or 7)
	if unit.cool==0 then
		unit.cool=unit.typ.reload+rnd(unit.typ.reloadrnd)		
		spawnproj(unit.typ.proj,lookat(unit.pos,ppos))
	end
	if(haslos and unit.typ.proj.seeking)irwarning=true
end

rocketairfriction=split"0.01,0.01,0.00225"

function updateprojs()
	local ppos=m_column(p_m,4)
	local losframe,losproj=frame
	for proj in all(projs) do
		local typ,vel,sprite=proj.typ,proj.vel,proj.sprite
		local pos=getspritepos(sprite)
		

		removesprite(sprite)

		
		if typ.propelled then

			local minv=m_cheapinverse(sprite.m)

			
			vel=m_transformvec(minv,vel)

			
			if typ.seeking then
				local tposw
				if typ.player then
					if(p_targ and p_targ.typ.lasertarget)tposw=p_targ.pos
				else
					
					if proj.cntr then
						if(proj.cntr.timer<=0)proj.cntr=nil
					else
						for c in all(cntrs) do
							if(rnd(1)<0.05)proj.cntr=c
						end
					end
					tposw=proj.cntr and proj.cntr.pos or ppos
				end

				if tposw then
					
					proj.tposw=tposw
					if(proj.losframe<losframe)losproj=proj losframe=proj.losframe
	
					local tpos,turn=m_transformpt(minv,tposw),{0,0}
					if tpos[3]>0 and proj.haslos then
						local turnrate=min(vel[3]/10,1)*typ.turnrate
						local r=euler(-sgn(tpos[2])*turnrate,-sgn(tpos[1])*turnrate,0)
						sprite.m=m_times(sprite.m,r)
						samwarning=samwarning or (not typ.player and not proj.cntr)
					else
						proj.cntr=nil
					end
				end	
			end

			
			m_column(sprite.m,2,v_plus(m_column(sprite.m,2),rndvec(proj.velrnd or 0)))
			sprite.m=m_fixup(sprite.m)

			
			vel[3]+=typ.accel
			rocketairfriction[3]=typ.friction
			applyairfriction(vel,rocketairfriction)

			
			vel=m_transformvec(sprite.m,vel)
		end

		local prvpos=pos
		proj.vel=vel
		pos=v_plus(pos,vel)

		
		local d
		if not typ.player then
			
			local d=linecircletest(prvpos,pos,ppos,3)
			if d and d>=0 and d<=1 then
				generateparts(typ.explosion,prvpos)
				local dmg=typ.dmg*(rnd(1)+0.5)
				p_health-=dmg p_v=v_plus(p_v,v_times(v_normalised(v_minus(ppos,prvpos)),dmg*0.01))
				sfx(7)
				d=true	
			end
		end
		if not d and pos[2]>=0 or linetest(prvpos,pos) then
			
			detonateproj(typ,pos) 
			d=true
		end
		proj.timer-=1
		if d or proj.timer<=0 then 
			del(projs,proj)
		else
			setspritepos(sprite,pos)
			addsprite(sprite)
		end
	end

	
	if(losproj)losproj.haslos=not linetest(ppos,getspritepos(losproj.sprite)) losproj.losframe=frame
end

function detonateproj(typ,pos)
	
	generateparts(typ.explosion,pos)
	if(not typ.r1)return
	
	
	local units=findnearitems(pos,gamelayers,typ.r1+20)
	for unit in all(units) do
		if typ.flg&unit.typ.flg~=0 then
			local upos=getspritepos(unit.sprite)
			local d=v_len(v_minus(upos,pos))
			d=max(d-unit.typ.colr,0)
			
			
			local f=0
			if     d<typ.r0 then f=1
			elseif d<typ.r1 then f=(d-typ.r0)/(typ.r1-typ.r0)
			end
			
			
			unit.health-=f*typ.dmg
			if unit.health<=0 then
				removeunit(unit)
				generateparts(unit.typ.explosion,upos)

				
				if unit.typ==mission.unittyp 
				and abs(unit.pos[1]-missionx)<=512 and abs(unit.pos[3]-missionz)<=512 then
					missionct-=1
				end
			end
		end
	end
end

function updatecntrs()
	for c in all(cntrs) do
		c.timer-=1
		if(c.timer<=0)del(cntrs,c)		
	end
end

function updateparts()
	local g=0.01 
	for part in all(parts) do
		local typ,sprite=part.typ,part.sprite
		local pos=getspritepos(sprite)
		removesprite(sprite)
		if typ.mode>=2 then
			pos=v_plus(pos,part.vel)
			if(typ.mode>=3)part.vel[2]+=g
		end
		setspritepos(sprite,pos)
		part.timer+=1
		if part.timer>=typ.duration then
			del(parts,part)
		elseif part.timer>=0 then
			if typ.r0 then
				if part.timer<typ.peak then 
					sprite.rad=lerp(typ.r0,typ.r1,part.timer/typ.peak)
				else
					sprite.rad=lerp(typ.r1,0,(part.timer-typ.peak)/(typ.duration-typ.peak))
				end
			end
			addsprite(sprite)
		end
	end
end

function spawnunit(typ,isfriendly,pos,ang)
	local sprite={
		layer=layers.sml,
		mdl=typ.mdl,
		pos=pos,
		ang=ang
	}
	addsprite(sprite)
	local unit={
		layer=layers.ebig,
		typ=typ,
		pos=pos,
		isfriendly=isfriendly,
		sprite=sprite,
		health=typ.health,
		losframe=0
	}
	if not isfriendly then
		unit.activateaccum,unit.isactive,unit.cool=0,false,typ.proj and typ.load+(rnd(typ.loadrnd))
	end
	addunit(unit)
end

function spawnproj(typ,m)

	
	local sprite={
		layer=layers.med,
		mdl=typ.mdl
	}
	local dir=m_column(m,3)
	if typ.propelled then
		sprite.m=m
	else
		sprite.pos=m_column(m,4)
		dir=typ.player and p_candir or dir
	end
	addsprite(sprite)

	local vel=v_plus(v_times(dir,typ.vel),rndvec(typ.launchvelrnd or 0))
	if(typ.player and typ.propelled)vel=v_plus(vel,p_v)

	local proj={
		typ=typ,
		vel=vel,
		sprite=sprite,
		timer=typ.duration,
		losframe=0
	}
	add(projs,proj)
end

function generateparts(partgens,pos)
	for partgen in all(partgens) do
		for i=0,(partgen.ct or 1)-1 do
			local ppos=pos
			if(partgen.rndoffs)ppos=v_plus(ppos,rndvec(partgen.rndoffs))
			spawnpart(partgen.parttyp,ppos,-(partgen.delay or 0) - (partgen.period or 0)*i)
		end
	end
end

function spawnpart(typ,pos,timer)
	local sprite={
		layer=layers.big,
		mdl=typ.mdl,
		pos=pos
	}
	local part={
		typ=typ,
		sprite=sprite,
		timer=timer or 0,
		vel={0,0,0}
	}
	if(typ.mode==2)part.vel=v_times({rnd(2)-1,rnd(1)-1,rnd(2)-1},typ.vel)
	add(parts,part)
end




function addsprite(sprite)
	local x,z=getcellidx(sprite.layer,getspritepos(sprite))
	add(sprite.layer.cells[z][x],sprite)
end

function removesprite(sprite)
	local x,z=getcellidx(sprite.layer,getspritepos(sprite))
	del(sprite.layer.cells[z][x],sprite)
end

function getspritepos(sprite)
	return sprite.pos or m_column(sprite.m,4)
end

function setspritepos(sprite,pos)
	if sprite.pos then 
		sprite.pos=pos
	else
		m_column(sprite.m,4,pos)
	end
end

function removeunit(unit)
	local x,z=getcellidx(unit.layer,unit.pos)
	del(unit.layer.cells[z][x],unit)	
	removesprite(unit.sprite)
	del(potactiveunits,unit)
end

function addunit(unit)
	local x,z=getcellidx(unit.layer,unit.pos)
	add(unit.layer.cells[z][x],unit)
end

function getcellidx(layer,pos)
	local x=mid(pos[1]\layer.csize+1,1,layer.cct)
	local z=mid(pos[3]\layer.csize+1,1,layer.cct)
	return x,z
end

function placespritesets()
	reload()
	reserved={}
	for y=0,63 do
		for x=64,127 do
			local t=mget(x,y)
			local m=ssettiles[t]
			if m then
				placesprites(m.sset,x+0.5,y+0.5,m.ang)
				mset(x,y,m.replace)
			end
		end
	end
end

function generatebuildings()
	for z=16,8176,32 do
		for x=16,8176,32 do
		
			
			local gnd,byroad=evalmappos(x,z)
			
			
			local w=0
			if gnd==14 then		  
				w=0.1
			elseif gnd==4 then 
				w=0.003+byroad*0.04
			elseif gnd==3 then 
				w=byroad*0.03
			end
			
			
			if rnd(1)<w and not isreserved(x,z) then
				addsprite({
					layer=layers.sml,
					mdl=rnd(arraydata"lod.building1:lod.building2:lod.building3"),
					pos={x+8,0,z-8},
					ang=rnd(4)\1/4
				})
			end
		end
	end
end

function evalmappos(x,z)
	local gnd=getgndcol(x,z)
	
	
	local byroad=0
	for sx=x-32,x+32,32 do
		for sz=z-32,z+32,32 do
			if(getgndcol(sx,sz)==5)byroad=1
		end
	end
	return gnd,byroad
end

function getgndcol(x,z)
	z=8192-z																									
	local mx,mz=x/128+64,z/128							
	local ox,oz=mx%1*8,mz%1*8   					
	local i=mget(mx\1,mz\1)  					   
	return sget(i%16*8+ox,i\16*8+oz) 
end

function placesprites(spset,x,z,ang,y)
	ang=ang or 0
	local p=maptoworldvec(x,z,y)
	local m=m_times(translate(p),roty(ang))
	for s in all(spset.sprites) do
		s.pos=s.pos or split"0,0,0"
		local pos,sang=m_transformpt(m,s.pos),ang+(s.ang or 0)
		if s.mdl.health then
			
			spawnunit(
				s.mdl,
				getterritory(pos[1],pos[3])<0,
				pos,
				sang)
		else
			
			addsprite({
				layer=spset.layer,
				mdl=s.mdl,
				pos=pos,
				ang=sang
			})
			local mdl=resolvespritemodel(s,0)
			if mdl==models.hill1 or mdl==models.hill2 then
				addsprite({
					layer=layers.solid,
					mdl=mdl,
					pos=pos,
					ang=sang
				})	
			end
		end
	end
	
	
	
	if spset.w then
		local a=spset.w*128
		add(reserved,{
			x0=p[1]-a,
			z0=p[3]-a,
			x1=p[1]+a,
			z1=p[3]+a  
		})
	end
end

function maptoworld(x,z)
	return (x-64)*128,(64-z)*128
end

function maptoworldvec(x,z,y)
	local wx,wz=maptoworld(x,z)
	return {wx,y or 0,wz}
end

function worldtomap(x,z)
	return x\128+64,64-z\128
end

function isreserved(x,z)
	for r in all(reserved) do
		if r.x0<=x and r.x1>=x and r.z0<=z and r.z1>=z then
			return true
		end
	end
	return false
end

function generateunits()
	for typ in all(unittyps) do
		if typ.genweight then

			
			for sz=0,8191,1024 do
				for sx=0,8191,1024 do
					generateunitsrange(sx,sz,1024,typ,typ.genct+rnd(typ.genr)\1,typ.genweight)
				end
			end
		end
	end
end

function generateunitsrange(sx,sz,rng,typ,cellct,weightfn,force)
	local pts,spawnct={},0
	for i=1,cellct*10 do
		local x,z=sx+rnd(rng),sz+rnd(rng)
		local mx,mz=worldtomap(x,z)
		gnd,byroad=evalmappos(x,z)

		
		local w=not isreserved(x,z) and rnd((byroad==0 and weightfn.w or weightfn.byroadw)[gnd] or 0) or 0

		
		local j=#pts+1
		while j>1 and pts[j-1].w<w do
			j-=1
		end
		add(pts,{x=x,z=z,w=w},j)
	end
	
	
	for i=1,cellct do
		local pt=pts[i]
		if pt.w>0 then

			
			local t=force and 1 or getterritory(pt.x,pt.z)
			if abs(t)>0.03 then
				spawnunit(
					typ,
					t<0,
					{pt.x,0,pt.z},
					rnd(1) and typ.angmask)
				spawnct+=1
			end
		end
	end
	return spawnct
end

function getterritory(x,z)
	return (x-2200)/8192
end

function generatemission()
	missionx,missionz=maptoworld(mission.x+0.5,mission.y+0.5)
	generateunitsrange(missionx-512,missionz-512,1024,mission.unittyp,mission.gen,mission.genweight,true)
	missionct=mission.ct
end

__gfx__
00000000666566656566656665111116656665660000000000000000000000006566656661111166656665665555555551111155555555556666666666666600
00000000666666666666666611000001166666660011100000111000000000006666666110000011666666665555555110000011555555550000005500000000
007007005656565656565611000070000156565601222100019991000000000056565110000700001556565655555110000d00001555555500011bbb3330000b
00077000666666666666650000d070d00005566612722210197999100000000066665000000000000056666655555000000d000000555555001fc333333333b3
000770006565656565655000d0007000d00055655222225059999950000000006565000d0000000d00056565555500d00000000000055555003333bb33355555
0070070056565656565650d00000000000d05656d82228d0da999ad0000000005655000000000000000556565555000d000000000d0555550000066660000000
00000000656565656565000000000000000005650688860006aaa600000000006550000000000000000055655550000000000000d00055550000055550000000
000000005656565656550d0000000000000d0556006760000067600000000000565000000000000000d056565550000000000000000055550000000000000000
00000000656565656550000000000000000000555555555555555555555555556500d00000000000000005655000000000000000000005550000000000000000
00000000565656565650000000000000000000565555555555555555555555555500000000000000000005565500000000000000000005550000000000000000
0000000055555555555060000000000000006055555511151155555551155555550000000000000000000565050dddd000000000000005550000000000000000
00000000565656565650000000000000000000565555515515155555155555555500000000000000000005565500000000000000000005550000000000000000
00000000555555555550000000000000000000555555515511555555551555555500d0000000000000d005555000000000000000000000500000000000000000
0000000055655565556d0d0000000000000d0d6555551115151555551155555555d00000000000000000d56505d00000000000000000d5050000000000000000
0000000055555555555d00000000000000000d5555555555555555555555555555d00000000000000000d55550d0000000000000d000d0500000000000000000
00000000555555555555d0d00000000000d0d555555555555555555555555555555d000000000000000d5555050d000d000000000d0d05050000000000000000
ffffffff505550555555d000d0000000d000d555000000000000000000000000555d000d0000000d000d5555505d00d000000000000d50500000000000000000
ffffffff5555555555555d0000d000d0000d55550000000000000000000000005555d0000000000000d555550505d000000d000000d505050000000000000000
ffffffff05050505555555660000700006d5555500000000000000000000000055555660000600006d55555500000660000d00006d0000000000000000000000
ffffffff555555555555555566000006655555550000000000000000000000005555555660000066555555550505050660000066500505050000000000000000
ffffffff505050505555555555677765555555550000000000000000000000005555555556777655555555550000000006777600000000000000000000000000
ffffffff050505055555555555555555555555550000000000000000000000005555555555555555555555550005000500050005005000500000000000000000
ffffffff505050505555555555555555555555550000000000000000000000005555555555555555555555550000000000000000000000000000000000000000
ffffffff050505055555555555555555555555550000000000000000000000005555555555555555555555550000000000000000000000000000000000000000
5555555550505050fffffff6666666666fffffffffffff5555fffffffffffff66ffffffff77f7ffff7ffffff77f77ffff777fffff7f7ffff0000000000000000
5555555505050505ffffff676777677766ffffffffff55666655ffffffffff6666ffffff7ff7fffff7ffffff77f77fff7f7f7fffffffffff0000000000000000
5555555500000000fffff67777777777776fffffff556666666655fffffff656566fffff7f7f7fff77777fffff7fffff77f77fff7fff7fff0000000000000000
5555555505050505ffff6676767676767676ffff5566665555666655ffff66666666fffff7ff7fff777fffff77f77fff7f7f7fffffffffff0000000000000000
5555555500000000fff667676767676767676fff6666555005556666fff6656565656fff7f77ffffffffffff77f77ffff777fffff7f7ffff0000000000000000
5555555500500050ff66666666666666666666ff6655550550555566ff665656565656ffffffffffffffffffffffffffffffffffffffffff0000000000000000
5555555500000000f6666666666666666666666f5550505005050555f66565656565656fffffffffffffffffffffffffffffffffffffffff0000000000000000
555555550000000066666666666666666666666655050500005050556656565656565656ffffffffffffffffffffffffffffffffffffffff0000000000000000
00000000000000000000000044444444444444444444444444444444333333333333333333333333333333333333333333333333eeeeeeeeeeeeeeee44444444
00000000000000000000000044444444444444444444444444444444333333333333333333333333333333333333333443333333eeeeeeeeeeeeeeee44444444
00000000000000000000000044444444444444444444444444444444333333333333333333333333333333333333334444333333eeeeeeeee77ee77e44444444
00000000000000000000000044444444444555555555555555554444333333333335555555555555555533333333344444433333eeeeeeeee77ee77e44404444
00000000000000000000000044444444444544444445444444454444333333333335333333353333333533333333444444443333eeeeeeeee777777e44040444
00000000000000000000000044444444444544444445444444454444333333333335333333353333333533333334444444444333eeeeeeeee77ee77e40444044
00000000000000000000000044444444444544444445444444454444333333333335333333353333333533333344444444444433eeeeeeeee77ee77e44444444
00000000000000000000000044444444444544444445444444454444333333333335333333353333333533333444444444444443eeeeeeeeeeeeeeee44444444
00000000000000004445444444454444444544444445444444454444333533333335333333353333333533333444444444444443eee5eeeee22e22e233333333
00000000000000004443444444454444444544444445444444454444333533333335333333353333333533333344444444444433eee5eeeee222222233333333
00000000000000004445444444454444444544444445444444454444333533333335333333353333333533333334444444444333eee5eeeee222222233333333
00000000000000004443444444454444444555555555555555554444333533333335555555555555555533333333444444443333eee5eeeee222e22e33303333
00000000000000004445444444454444444544444445444444454444333533333335333333353333333533333333344444433333eee5eeeee22eeeee33030333
00000000000000004443444444454444444544444445444444454444333533333335333333353333333533333333334444333333eee5eeeee22eeeee30333033
00000000000000004445444444454444444544444445444444454444333533333335333333353333333533333333333443333333eee5eeeee22eeeee33333333
00000000000000004445444444454444444544444445444444454444333533333335333333353333333533333333333333333333eee5eeeeeeeeeeee33333333
0000000000000000444444444444444444454444444544444445444433333333333533333335333333353333ffffffffffffffffeeeeeeeeeeeeeeee33333333
0000000000000000444444444444444444454444444544444445444433333333333533333335333333353333fffffff44fffffffeeeeeeeeeeeeeeee33333333
0000000000000000444444444444444444454444444544444445444433333333333533333335333333353333ffffff4444ffffffeeeeeeeee88ee88e33333333
0000000000000000535353555555555544455555555555555555444455555555333555555555555555553333fffff444444fffff55555555e88ee88e33303033
0000000000000000444444444444444444444444444444444444444433333333333333333333333333333333ffff44444444ffffeeeeeeeee888888e33030303
0000000000000000444444444444444444444444444444444444444433333333333333333333333333333333fff4444444444fffeeeeeeeee88ee88e30333030
0000000000000000444444444444444444444444444444444444444433333333333333333333333333333333ff444444444444ffeeeeeeeee88ee88e33333333
0000000000000000444444444444444444444444444444444444444433333333333333333333333333333333f44444444444444feeeeeeeeeeeeeeee33333333
feeffeeff11ffffffffffffffffff11ffeeffeeffffffffffffffffffffffffffff1fffffffffffffffffffff44444444444444f666666660000000033333333
1ee1fee1eeeeffffffffffffffffeeeefeeffeefeeeeffffffffffffffffeeeefff1ffffffffffffffffffffff444444444444ff666666660000000033303333
1ee1fee1eeeeffffffffffffffffeeeefeeffeefeeeeffffffffffffffffeeeefff1fffffffffffffffffffffff4444444444fff666666660000000033030333
feeffeeffffffffffffffffffffff11ffeeffeeffffffffffffffffffffffffffff1ffff11111111ffffffffffff44444444ffff666666660000000030333033
fffffffff11ffffffeeffeeffffffffffffffffffffffffffeeffeeffffffffffff1fffffffffffffffffffffffff444444fffff666666660000000033333333
ffffffffeeeeffff1eef1ee1ffffeeeeffffffffeeeefffffeeffeefffffeeeefff1ffffffffffffffffffffffffff4444ffffff666666660000000033303333
ffffffffeeeeffff1eef1ee1ffffeeeeffffffffeeeefffffeeffeefffffeeeefff1fffffffffffffffffffffffffff44fffffff666666660000000033030333
fffffffff11ffffffeeffeeffffff11ffffffffffffffffffeeffeeffffffffffff1ffffffffffffffffffffffffffffffffffff666666660000000030333033
02233333333333333333333333333343020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
a7343434c5747474b534343434c7a7a7a7a7a7a7a7a7a7a7b63434343434747475343434343474f574343434343434343434c47474b4343434343435a7a7a7a7
732030401010101010101010108090a0830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
b63434347474747474343434c7a7a7b6343434c6a7a767b63434343434347474753434343434c474b434f43444363636366434343434343434343435c6a7a7a7
112131411111111111111111118191a1110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
343434c574747474743434c7a7a7b634f4343434d4d4d636366434f43434c47485363636643434343434343435343434344536366434f434443654663434c6a7
032232420303030303030303038292a2030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
343434747474f774b4d4d417a7b63434343434343434343434353434343434343534343435343434343534343534343434353434466434343534463634343434
03516171030303030303030303b0c0d0030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
f43434747474747434d4d4a7a7343534343434343434343434353434443636366634343435343434d4353434353434343435d6d4343534343534343434f43434
12121212121212121212121212b1c1d1120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
343434747474747434d5d4a7a7345656643434f43435343434353434353434343434f43435343444555654266634f7343446d4d6365554365536363664343434
13131313131313131313131313b2c2d2130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
343434c4747474b4343534a7a7b734343534343434453636365636366534f4343434343446363666d434d434343434343434343434d535343534343435343434
2016167000d1080824ab08c64a081bb5081b5408c6581579a71579588696a786965826f9a726f9589717a7971708f22e08736e08358908b5c99987a86687a899
3664343474747434343534c6a7a7b7343534d4d43435c574b53434d4d53434d53434343434343434343434f4343434343434343434d534343534343435343434
15776615776887a89787a897a43768a43708e69808f7a808776708f7571410081008515010203040501ca008842f5140a0b0706010e01008080340e0f011011c
3435d4d4c474b4343435343434c6a7343534d4d43435747474f434d43534343534c574343434f43434343434343434343434f434343434c575b53436563654d4
80ef0808014080c0a060102108842f6340216191411cd01008080140d09070b0107108842f634071315181186008d084e140607090801880087bd001408090d0
3446d6d6643434443656365454d697365636d6d6545674f5743434344536366634c474b53434343434343434343434f43434343434347476a574343434343534
c010a1100808e340a1b1d1c1301616237000d0080824ab08c64a081bb5081b5408c608f22e08736e08f5f70876389987a86687a899c44766c447141008100851
34c574b54636546634343435d4d4a7b73434343435347474b434343445d6343434347474f5b53434343434343434353434343434f434c474757434f434345536
50102030405014d008842f6340d0c0a0b01060100808034060709080301607365000a27508537523327508ec75234b8a08538a23328a08ec8a234b7574918a08
347474743434353434343435d4d4a7a734f434d4653474743444363665343434343434c4747574343434343434343534e6343434343434343534343434343434
9b75089b8a749175e5cd8ae5cd8ae53275e5327be5cd7b08ec7b08537be5328408ec84085384e5cd84e5327508758a08758623838623d67923d6792383f6c204
c57474a474b5456434f734353434c6a7b73434343534c4b43435343445d434f734343434c475b434f434353434343544565436365436543666f4343434343434
f6c25609c25609c2048a271e8a27c17b271e7b27c175271e7527c184271e8427c12c01081008014001d071810140e0f041111c20081008b1402060804018e1fc
74f57486767665e4343434343434c7a7a7b734344536365436663434353434343434d534343534343434353434344566343534d4d5d435343434343434343434
d1085140e1d1122218c103d1085140c1b1f10218b10891535140b1e122f118d10891ac5140d1c10212101208100861401202f1221801100808315001902040d0
74747474747435343434343434c7b6c6a7a7b734353434353434f434353434343434d534446634f43434463654365636366534d4d5d445363636343434f73434
18c008b4c03140c060209018f0081ba03140f0c0900118e0ef08083150e08060c0f010d00892cdb140d04080e02c5010080851405042f0a1514070a0e0322c30
7474747474b435d4d4343434c7b63434c6a777d4d534343434343434353434343434d534353434343434343435343434343534d4d4e535343434343434343434
ef080851403072d0b051409101821018a108aea33140a1f0019110b008ad8d3140b0d0e0a01872087e9c01407230519218820855800140820181a21810080f44
747474b4443656d4d43434c7b634f43434a777d4d5343434343434c575b5343434445636565436543434f434353434f43446343434343534c5b53434343434c5
01401082a26118d00846bf0140d07292711071100808516071925161a28118320846bf014032e011521842080f4401404250316218f00855800140f042624118
7474b4343534343434c7a7b63434343434a7a7d4d534f73446543676a57434f434353434d4d5d4d5d4343434463664343434343434c57574f574343434343474
70087e9c0140703252211021ef0808516021521141623140160736235000017508537523327508ec75234b8a08538a23328a08ec8a234b75e5cd8ae5cd8ae532
365436366634f43434a7b6343434f434c7a7a734353434343435c57475b4343434353434d4d5d4d5d43434343434353434343434c574757474b43434343434c4
75e5328613838613d67913d67913831c20081008b1402060804010d0081008e140d001f0e028c01008083140c02040905140c0903010181008abf031401050b0
d446643434343434c7b6343434343434a7a7b63435343434c57574748636543636663434d4d4d4d4d43654363636562636363636769496767636365436363636
c01890080b5f314090a0703028a0ef08083140a08060b05140b05070a018b00808103140b06020c010900892cdb140904080a040160736335000807508627523
d4d43534343434c7b63434f4343434c7a7b644365636363676a674f5b4343534343434343434d4d4d43435343434343434f43434c47574747434343534343434
327508bd75236b8a08628a23328a08bd8a236b1880ef080831408060507018600848103140602010501820100808314020403010188008942fb1408070304010
44365664f43434a734343434343434a7a734353434343434c47474b43434353434f634343434d4d4d636663434f43434343434343435c474b43434d5d4343434
20081008b1402060804060262796467656250001c8e6ebc837ebc8e614c8371437e6eb3737eb37e614373714c808fe3708fec808ef3708ef370801370810c808
35343435343434a7343434343434c7a7b634353434f634343434d4d4d43435343434343434343434343434343434343434d4d43434353434343434d5d4343434
10c808011810081008e14010507030388010080851408070506051406050c0a051407080d0e03820ef08085140201030405140102090b051404030f0011c8008
66343435343434c6b734343434c7a7a734343534343434343434d4d4d63666343434343434343434343434343434343434d4d436366534343434343534343434
bfe90140804001d01c2008bf1601402060a090106008ef08014060204080105008500ae1405010b0c010300850f5e1403070e0f08026279646765686962500c5
c574b54536e43434a734f43434a7a7b634343534343434343434d4d4d434343434343434c57474b5343434343434343434343434343534f43434344536543636
c8e6ebc837ebc8e614c8371437e6eb3737eb37e614373714c808fe3708fec808ef3708ef370801370810c80810c808019708ba9727ba97081b97271b6808ba68
7484766634343434a734343434a7b634343435343434343434343434343434f43434c574747474743434f734343434343434343434353434343434353435f434
27ba68081b68271b9708c79727c79708389727386808c76827c76808386827389708e49727e49708459727456808e46827e4680845682745a8e61457e61457e6
7475b43434f4c7a7b634343434a7b734343446366434343434343434343434343434c4747474f674b53434343434f4343434343434463664343434d434353434
eba8e6eb5708efa808efa8081057081057d61437d614c8d6ebc8d61437d6eba8d6eba8e7efc8e7ef37e7ef57e71037e710c8e710a8d61457d6eb57e7efa8e710
343544363434a7343434343434a7a7343434343435d4d4343434c5f5b53434343434c5747474747474343434343434343436366434343435343434343435c574
a8d68457d684a8d67b57d67b373738c837389737389737eb97371bc8371b68373868371b6837ba9737ba373745c837459737459737386837456837386837c797
545666343434b6343434343434c6a7b73434f43446d6d6543636c474b4343434e63474747434c474b43434343434343434343435343434d5343434343435c4b4
37c79737459737146837456837146837e49737e4688010080851408070506051405070235351406050c0a051407080d0e0514070e0b3235140c05053936820ef
3534343434343434343434343434a7a7343434343434343534343434344454365634c474b434343434343434343434f434343446543636653434343434463636
08085140201030405140102090b051404030f001514010b083335140f03043c351403010334328d20808ffe140d2c093f3e140b0e2738328e3081008e140e353
3534343434343434343434343434c6a7343434343434344536363636366635343434343434343434343434f43434343434343434d434343534343434f4343434
2313e1403363d343286308500ae14063338373e14053e3f39328130850f5e1401323b3a3e14043d304c328f2080810e140f2f0c304e140e003a3b31c920850f5
353434343434343434343434343434a7b73434343434343534343434343435343434343434343434343434343434343434343434343434353434343434343434
__map__
1e04292a302f42290180801503293d411504292f403d022afe808015032a42311504302a313ac12b8005a01e042b2c2e2d422c01808015032c433615042e2c36434343434343434343434343436c7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a7a6b4343434343434343434353434343434343434343534343434343434343
37022bfe808015042b2d3f3e15032b3e44c12c8001801e042c2b2a29412c01808015042c294143012afe808015042a2b4442410880fb9e10040804100d410280434343434343434343434343434343436c7a7a7a7a7a7a7a7a767a7a7a7a7a7a6b43434343434343434343434353434343434343434343434343435343434343
fb61100402060a09c11b8080fe15041b1c201fc1110180801e0411121413014780fe80100447450648c1138080fe150413141817014980fe8010044948024ac1434343434343434343434343434343434343436c7a7a4d7a7a4d757a7a7a7a6b43434343434f4343434343434354434343434343434343434463456643434343
17fe80801e0417181615014b80fe8010044b4c4a46c14b80fe8010044b47494c01158080011504154d4e11014d80800115044d16124ec1238080fe15042324285c474343434343434443434343434343434343436c7a4d7a7a4d7a7a7a6b4343434343434343434343435e4d6356434343434343434343436e43534343434343
27c1190180801e04191a1c1b015180fe801004514f4552c11ffe80801e041f201e1d015380fe80100453544650c15380fe80100453515254011d80800115041d4c4b434463634563664343435c5b43434f434343434d4d4d4d4d434343434343434343434343436346434d434353434343434343434343434343534343434343
55561901558080011504551e1a56c1210180801e0421222423014f80fe8010044f575808c127fe80801e0427282625015980fe8010045950045ac15780fe801043434353434353434343434347475b4343434343446d6d6d6d6d464343434343434343434343434364456d6d6365634343434343435c475b434353434f434343
0457595a5801258080011504255b5c21015b80800115045b26225c096275696c64696e67310c00084c80184c4c184c80e74c4ce7b38018b34c18b380e7b34ce74343435343434d4d4343434347474743434f434d5643434343435343434f4343434d434d4343434f435343434343434343434343434747474343534343434353
81010180801504010204038107fe808015040708060581038080fe16040304080781058080011604050602010108800180170408040206096275696c64696e676363635643434343434343434c474b434343434d534343434343534343434343435d435d434343434353435c4343434f4343437c7b4c474b4343534343434353
320f0008598059590d595980a6590da6a68059a60d59a680a6a60da6810880018017040804020681010180801504010204038107fe808015040708060581038043434353435c474343434343434343434363636366434f436d635643434344636365636643434343435343475b4343434343436c7a4343434343534344636365
80fe1604030408070105808001160405060201096275696c64696e67330800083680363636363680c93636c9c98036c93636c980c9c936c981010180801504014343435343474743434343434343434343434343434343436e43534f43435343434343436f43434462656347475b4343434343437a7b43434343534353434343
0204038107fe808015040708060581038080fe160403040807810580800116040506020101088001801704080402060463616d701300169b80429b72429b80bd43434353434343434f444d434343434343434343434343434343534343435343434343434343435343435c4747475b43434343436c7a7b43434353435343436f
9b72bdc48042c47242c480bdc472bdb06bbdb06b422d80b75680b72d80e05680e0426eb7426ee02d802d56802d2d8056568056426e2d426e56c1095707801b04434343646363464343534d4d434343434343475b43434343434364636363554d4d4d4d4343446366435c47474747474343434f43437a7a434f43646356434343
0904020a820b2e1e803b040b0f100d3b0411151613020fd11e8033040f0c0e103304151214168108a807801b0408090a0681010180801304010204038107fe80434343434f43546d4353434343434343435c474743434343434343434343534d7a7a4d636356435c4747477f4747475b43434343437a7a434343434353434343
8013040708060581038080fe1e05030409080701058080011e0505060a02010663616d706c6f0e0006a5802ba580d4de802bde80d4c263d4c2632b8105d92680434343434343534d4466475b4343435c47474747475b4343434343434343544d4d4d4d434353434747474747475f4747434343437c7a6b636363636356434443
1b040506030481052626801b040502010681028080fe1e0302050401038080011e030306010763686f707065720c00388673bc866abc827b097973bc796abc7d434343434343646356434c475b434347476f47474747475b437f4343434353434343434343534343434c474747474747434343437a7a43434343434353435343
7b098d78638d5d63727863725d638d76a0725d988d5d987276a08467467b79498479497b67468271147d711472768c8063048d768c80620c72777c8d777c72724643434f43434343534343474b4343474747474b4c475f47434343434d4d546363464f434354636343434c4747474b434343437c7a6b43434343434353435343
8b8d728b72727b8d727b5d738b5d768c5d767f5d737fa1767fa1768ca1738ba1737fdb596526599eda596125599a6559249e59d96159269a59db866fbc866abc534343434344634565636343437f434c474747434347474b434343446d6d6643435343434d5d4343434343434343434343437c7a7a4343434343434364636563
8d5f988d6e9d796abc796fbc725f98726e9d7a5d63855d63c1088001801b04080d0c0a0227800180300427282a2930042b2c2e2dc107fe80801306070b32310d534343434353434e43434343434343434c474b4343474b434343435343434343435343434d5d4343434343434343437c7a7a7a7a6b4347475b43434343434343
088124fe808013042425262381178165fc1304171c2524811c84017c1b041c1e2625011e988f0413041e1a2326c10e01808013060e090a0c353681210180801353434343435343434343434343434343434343434363636345636356434f434d635563456366434343434343437c7a7a7a7a6b4343434c474743434f43434343
0421221f20811b8065fc13041b15201f8119698f031304191d2221011d7a017c1b041d1b1f22c130fc8098130430020d318101fb809c1304012f320b012ffc80546363456366434343434f434343434343434343434343435343435343434343434d436d4343437c7a7a7a7a7a7a7a6b43434343434343474743434343434343
991f042f303132813504779b1304350c053381338080fe1308330502302f0104348103809a031303031606810c8007a81f040c0d0205c10e04769d13040e363456434353434343435c474343437a7a7b4343434f4343434343435c57474343434343434343437c7a7a7a7a7a7a7a7a7a7a7b43434f4343474b43434343434343
04013604779b1f0436353334c11401807b130414121006811006855c130410120a0901128007581b0312370a8114017772130414061618c10ffe817b13040f135343435343434343474b4343436c7a6b434343434343434f434347574743436346434f437c7a7a7a6b43434343434d4d717a7b43434343434343434343434343
03118107f9805a130407080f11010f8007581b030f0838c1138044ef1b0313141841128007581b04120f383701148003661b0414130f120116fe77721304160353434353434f434343434343434343434343434343434343434347574b4343435343437c7a7a6b434343434343435d4d7a7a7a7b4343434343437c7a7a7b4343
13180863686f70706572320c00178072bc807a098d77628d5d62727762725d628d759f725d978d5d9772759f80664580784880711472768b8062048d768b80625343434343434343437c7b434343434343434343434343434344636563636d6d56437c7a7a6b434343434344636355636c7a7a7a7a7b43437c7a7a7a7a7a7a7b
0c72767b8d767b5d758b5d767fa1767fa1758bc103fe808013040307090401167b017c1b0416171013c10a01808013040a050608011484017c1b041415120ec166434343434343437c7a6b4343434f4343434343434463636356434343434d4d537c7a7a6b4343434343435343435343536c7a7a7a7a7a7a7a7a7a7a6b6c7a7a
0c0c884c13040c0b06050202fe80803304020d110f33040c0b0d02810a0d6fb413030a08018101f26fb413030109078103f3804a130403040b0c810b8007581b43434343434343436c7a4343434343434f43434343534343435d4d43437c707a787a7a6b43434343434343534f4364636563466c7a7a7a7a7a7a6b4343436c7a
030b040681048001801b040409080601088012c01f030809010863686f70706572330b000b8071c0807a018e7760805a607177608e74a1805a997174a1806441434343437a7b43434343434343434343446363636366434f435d4d43437a7a6b53434343434343534343435343434f4343434343434343434343434343434343
807844806f0cc20a01808013040a09040533040a090b0281080e467e13040805040701081c3ca71f030807018103f0476d13040304090a8103ef437d13040306434343436c7a7a7a7a7a7a7a7a7b43435343434d4d4d4343435343437c7a6b435343434f4344636563636365636363634343434343434343434343434f434343
07040101e33ca71f030107060668616e67617215000ac936c9c980c9c93636c980363636c93680c93636363680368024368024c9810a61048036040a05070981434f4343434343434343436c7a7a7a7b4343434d4d4d4343435343437a7a43435343434343534343434343434343435c47475b435c475b43434f434343434343
019e04803604010a090381080180803504080705060102fe80803504020103040568696c6c317a00058080ffff80808080000080808039808102b71c481e030243434343434343434f434343436c7a7a7a7b4363556345636d66437c7a6b434354636363636643434343434f4343434747474747474747475b43434343434343
05038104481cb71e030405018103481c4816030305040101b71cb715030105020568696c6c3249010a0c804c808046f3804c465480807180b964800c80b380807b434343435c475b434343434f43436c7a7a434d5d4d5d434d7c7a7a6b4343435343434343434343434343434343434c4747476f4747474747434344636d6d6d
b9f380b3686ea28103b60d8015030309068104331a80150304070181077b1ccf160307040881017b1c301603010204c1066507611e030605028105b7119b15037a4343434347474743434f434343437c7a7a7b4d5d4d5d7c7a7a6b43434f435c5743437f43435c475b434343434f43434c474747474747474b434353437c7a7a
__sfx__
a801000a306103061030630386303162036620326102d610316103161000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
010800051a55000500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500
190a00051a3411b3411c3411d34100300003000030000300003000030000300003000030000300003000030000300003000030000300003000030000300003000030000300003000030000300003000030000300
000100001a6501a6501a6601966018660176501765017640166401564015630146301362012620116200f6200d6200b6100861005610026100060000600006000060000600006000060000600006000060000600
0003000006620096300d6401065013650196501c6501e6501e6501e6501d6501b6501a65019650176501565014650106400e6400c6400a6400863008630076300663005630046200362003620036200361003610
000200002661027620286302a6402b6402d6402e6502e6502e6502e6502d6402c6302c6202b6202a6202961028610276102660024600216001f6001e6001b60019600166001260011600106000f6000e6000d600
900500002361024630246502463022600216002361024630246502463022600216002361024630246502463022600216002361024630246502463022600216002361024630246502463022600216002260022600
000400000b6700c6600c6700d6600d6500e6600e6600e6500e6500d6500d6400d6400d6400d6300c6300c6300b6200a6200962009620096100961009610086000860009600096000860008600086000860008600
d84580a9050500440002c3311026154100242004c0405026078711e410050300840005c3311c5115410050400ac0009c100ec43164100904006400028100e03416410024100601028507160001d4240023527056
6ad86d6a0550429a53002353a6041695300e423a6042963200a450060429a0000235006041652400e4005504096322a532278002780001d40002031652430035002030962430c4018b00278452a53218b0018b45
1918370418b112a94512a001876600a45012210060000631040211541112c001887700a00360201844117031012010180000623040010f01009c040380000a7716420030200a040070101c80000a77370201c451
080605c1090101a4610272000a000103104420060600b0310506012411014500103100a0001433040311747010c040c87700a001f0200c40114011012400060000631050400a4010c030014303eb000062104430
49ce2c491180000a771d02011070150210125000600006310405004070114000d40000a00150200d0700441001400018000062105400134210e46005046311662f53711000084030064431800366032c8330eb00
076d69730eb0036a742c8333106209d000880001800170200842007410012303eb0000621040300742004c000240000a001502002400084100121000a003e3310401003430064000580000600160200504001020
07018080335462c526010000f8002a110002563d3660a2102c9503df110a21013a503db002a5052c95011d110a605002650c406112601ee010c8001c14421d010897111244017202d30400621044200601001c00
706f73743e020074000a4600142000d660027304420094700cc04048003eb0015020040300541001410001110027304410080700bc0001800006001a410014100540001011009001502001010044100747635127
61d7a8531b0000253200632274662743200a452746618b4500632187662784500a451876618b7000a4531900187072d9450e66618707006320ea00278702d532315662784221d442861509b5121d441a61509b42
5761d46517b5121d351a61517b5100a641a6060cb5100a251a60614b4200a64286060cb4200a25286061472621d44255150973521d44175150972621d35255151773521d35175151773500a64175060c73500a25
9cc2138000a64255060c72600a2525506147633f51636577235633f961365771c255275161a5361ca7100a003aa0000a7100a613aa001ca62349002c2271c63529516175461c62631516255071ca423790028637
350401023eb003e02013431154013e02023432254020264000a003e373044400c0400707304410044500a8100d800006003e0200d001024003e020050300f070017410180000623044411a0611bc000140000a00
353f403604410017420180000623044422a0622b400310721e8003b020314633e413016632e0710065304463350333ec042f87700a00350202f0032e46201473113710061304473320230050035c051e80033020
18178123016303eb0000623044300803005c041f87700a00350201f0021e46101653113710061304453380533c400011721e8003b020015533c014014332e07100653044330111439c041340000a001902013021
811180800180000641044122404227c0028800018001902028022220320163200a003e321044322803225c002180000600140202101224412014223eb0000271044222601221c001880001800190201802112031
d89a61d701021044011202113c001780000a77140201704116421014213eb00002710442116011110402f527341072f517341131b0001843200632274662743200a452746618b4500632187662784500a4518766
020105811a61517b4221d35286151773521d35175151772621d35255151776300616369002356300a61369001ca7100a003aa0000a7100a613aa001ce000480000a773e02004040074100123000a000107304030
1b0008270140000a00350200101004410016303eb000062304430080300501411800018003b02011011144113b02015031184310244000a003e743044400a0600b443044600e0010f0402f527341072f51734513
0806050300632274662743200a452746618b4500632187662784500a451876618f000480000a773e02004040074100123000a0001073040300240005c000140000a00350200101004410014303eb000062304430
031704053050624560000012680026c45002322680019f4500e45189001816600245189002726600e3213a0018d320024513a0027e3200e322c90036d11002372c90009e1100e400440000600006210440002020
840178840604007431044400a0600b431044600e0010f42030506241662f560000202680026c45002322680019f4500e45014000060000621044000202003030325762355625127010000f80037500006373e347
090f0cc13ef300460007a203eb0037560389200dc30046600027601007086000fa40018002e560309400dc7008660017202d30400231044200601001c000740000a0035020074000a4600142000d660062304420
5851c4ae048003eb0016020040300541001410001110062304410080700bc0001011009001602001010044100140000a0001051034000342009417215662c5063517623146060002440500632185052b40500e54
8297178200632276052b87200e54276050470522112111161db7222d652e216220463a0512817426c313a051172742644711163395043c44711125395131493011163066043c8301112506613141460303728531
011e0415176103617300e543e8002707322d653e01622c0422d6501b000bf04006320131622c0408800018001902008020020300137000a6601721040701a45110c001380000a771e02013021184310162100a00
040d191a1601111c001140000a00150201101114411014313eb0000621044311803115c001b8003e8661e0201b051190610127000e041342104070104700dc001087700a0013020104511c470016600180000611
804210140e4000f800130731b0200f06119460027400060000201044400a47120001044500c02221c00090501090014020090100405001250002310732104050040400bc000bc2710900140200b0400606001060
031d1f10040600601009c001e40000a00150201e0021f461012123eb0000621040122102223c100580015210140200506009400100200c420230221002001440200710341000a242b321044100a4500700104050
7f335468044300b40222050335062d166215272e516281130600014424006320c5052b42400e540c50504b5300632336052b85300e5433605043463a0512817426c313a0511727426477111633f5043c47711125
07088105030372853102e31178101761036d040a8002cf04150200a011130600134000600006410404004010064000d40000a00350200d07010470012200246600621040200340002c0006c672d9001502006420
010b80130061701021044200601001400038002cd6714020030200843001611002732c371044111240114c000a80001711150200a0600b440012603eb000061104060130210bc000940000a00130200940112050
050708813e451044501440109050335062d166215272e51628513050000845300241045441e45300e35045440eb24002413b6441e82400e353b6440ef00040102d900150200441001010012303d7660062104030
6b6b4f80058003350014020050300240001610002663d3210441004040074000880001800190200802002030044172854630102000422d900210362b5022d9001e3362b97512a0021c412b50212a001ef412b975
847d63842bd572b505274562b5322b505159212b53214605278212b5741460515136219752655600336219041965600b0021d57196061ef41219042b1750f9211e5742d516046662b9202d5562c666239623d556
090c19163d5562c667239620e65626a70039321065623a0103d120c65623a6003d12017210060000661044211301006c041f80000600110201f0021b061016010060000631044010d4500f8100940000a0016410
21810401040600b460198101087700a0016410100510e031040701a4010fc041980035e171502019460110510144000a003e3710444019051104000e800006001e0200e4700b0600176100a003f701044611e012
c121fe8000a00150200441114011012401fb0013721040400a03117c001587700a001502015040170410161100a0001421044111504114c000a00200e15150200a02012031014310060000661054311601114041
01801c040067104402220021fc002680001800174102602228c0023c6600e731602023022264220162200a00010310442226042274002701100e73160202704224412012610180000671040611b0711d40022800
02040305220711b002012501bf021172103050084300163037f5200621044300803005c0001800006001502001420060100161024c021172103410040500161000a4608721034100a4300140008c520062104400
846d6bac331462910732002004412d9001f0362b5712d900203362b90612a001fc412b57112a0020f412b9062b5560e9002bd672b105264562b1322b105119212b13214205268212b1741420511566239202d556
801c04192d5162c6672b9203d516046672b9623d5162ce0406800018001d420060400a02002c04098000da771e0200946011001016110180000671044111242114c001887700a001f02018441170310164100600
040e0f0b1501117c001480000e771102014421190410103100a0001401040311701113c00118000180017020114600b470012600180000231040600b46009c001087700a0016020104010f0700107000a0001071
057368690cc000ac5521e05154100a04007c0007c372ba001502007040064200160000a0001421044000503002c000302221e0515410030200ac000380028b44154100305007400010402ba00150200101004410
810324a130513200000946600671265561f46600a062655620b1100671196561f81100a061965620b002bd67016401bf021172103440084300163037f5200621044300803005c000180000600150200142006010
d4a757d41172103410044400161000a460872103410094300160008c520062104400020200340006800018001d420060400902002020345062e556060002c04500a13181153d245179251856614b412d92518635
525e6d412766614f3200264272152bc3221552275062b43612552181152b0452155218a000c94121552275351473612d6327a0032a4100a13272153d24500264279003263600264182153d6362d925182152b446
1a13c1201e56601d512911523a1101d511621523a1101175162151e1670b9023c1241d267049073c55430f10049070365430f1004d610365420e14138000180010020130100e460100201a0610a0311b0200d061
811d04630065433711040021f40222c002880000a77100202843229052016220180000621044222643228c002a87700a00150202a4422b0620124200a7700231040422a062254002980001800160202943226452
1980dc2800611044611e47120c0022c57239001302022402230220122200a000141104022230711d40021800018001b020214711e4120365100e763c611044510542118001044200802115001040201b04101c10
8312800313020190011106010020104400b40110020174410c4700360100a0001411044011c4600c001040600d0700f001044500a06111c101b80000a77130201b01106420100200503007040100200441012451
4ca7522b1620104011030101300104430060511645104030124111ac0016c7700a0015430160500b44014040074000f40000a00154300f070024100440017420345062e556320300002118900322451292527a00
13040c0b181152bc3200a13272151434500264291151e566011752d5041b64612d12126041ba3112d12126041e931121750022430b000b907002241da000b902013200060000651040200701005c040c8000bd17
040508030d070010113eb0000233040111141114c00090202390013020090500b060012703b71600611040700d47010c00108000060013020104700a440014600060000651044600b0500fc00048000a74113020
804081040163000a6425711044300640002c000787700a00150200702003030014200180000621044200240008420345062e55633420000400f9003d67408d3630a0000903081410f1441880300e633024427774
0480ca1900a5419411040200504003c00078000cf26130200703001010012200060000651040200701005c000787700a0015020070200303001420018000062104420024000800030a003da0308d360f90000d00
001000001302004420084100163000a6425711044300640002c0004800018001b0200443002420016303eb00006210443004410064000540000a0015020050100104000000000000000000000000000000000000
