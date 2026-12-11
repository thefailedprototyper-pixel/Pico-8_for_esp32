function all(a)
    if (a == nil) return function() end

    local t = {}
    local i = 0
    local n = #a

    for x = 1, n do 
	t[x] = a[x]
    end

    return function()
	if(i <= n) then
	    i = i+1
	    return t[i]
	end 
    end	
end

sub = string.sub

function add(a, val)
    if a != nil then 
	table.insert(a, val)
    end
    return val
end

function del(a, val)
    if a != nil then
	for k, v in pairs(a) do
	    if val == v then
		return table.remove(a, k)
	    end
	end
    end
end

function count(a)
    return #a
end

__assert = assert
function assert(cond, msg) 
    if not cond then
	printh("assertion failed:")
	__assert (false, msg)
    end
end

yield = coroutine.yield
cocreate = coroutine.create
coresume = coroutine.resume
costatus = coroutine.status

-- constants for input/buttons
⬅️ = 0
➡️ = 1
⬆️ = 2
⬇️ = 3
🅾 = 4
❎ = 5

function foreach(a, f) for v in all(a) do f(v) end end

🅾️ = 4

_G["\226\172\133\239\184\143"]=0; _G["\226\158\161\239\184\143"]=1; _G["\226\172\134\239\184\143"]=2; _G["\226\172\135\239\184\143"]=3; _G["\240\159\133\190\239\184\143"]=4; _G["\226\157\142\239\184\143"]=5; _G["\226\172\134"]=2; _G["\226\172\135"]=3; _G["\226\157\142"]=5

function deli(t,i) local n=#t i=i or n if i<1 or i>n then return end local v=t[i] for j=i,n-1 do t[j]=t[j+1] end t[n]=nil return v end function pack(...) local t={...} t.n=select("#",...) return t end function unpack(t,i,j) i=i or 1 j=j or #t if i>j then return end return t[i],unpack(t,i+1,j) end local _chr=chr function chr(...) local n=select("#",...) if n<2 then return _chr(...) end local s="" for k=1,n do s=s.._chr((select(k,...))) end return s end function stop() end function reset() pal() palt() clip() camera() fillp() color(6) end function run() end
do local mt=getmetatable("") local oi=mt.__index mt.__index=function(s,k) if type(k)=="number" then return sub(s,k,k) end return oi[k] end end
