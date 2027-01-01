--@name Metal pipe
--@author Kit (MIT License)
-- https://kitkatkittycat.nekoweb.org
-- Downloaded from https://codeberg.org/kit-katkittycat/starfall-chips/
--@shared
if SERVER then
	local pipe = prop.create(chip():getPos()+Vector(0,0,50),Angle(90),"models/sprops/cylinders/size_2/cylinder_3x36.mdl",false)
	pipe:setPhysMaterial("metal_bouncy")
	pipe:getPhysicsObject():setMass(35)
	pipe:setMaterial("debug/env_cubemap_model")
	local OHMYGODDONTSPAMIT = false
	pipe:addCollisionListener(function(cd)
		if OHMYGODDONTSPAMIT then return end
		if cd.HitEntity:isPlayer() and isValid(cd.HitEntity:getEntityInUse()) and cd.HitEntity:getEntityInUse():entOwner() == cd.HitEntity then return end -- I have NO IDEA how this works so accept this as black magic fuckery
		OHMYGODDONTSPAMIT = true
		local speed = cd.Speed
		timer.simple(0.25,function()
			OHMYGODDONTSPAMIT = false
		end)
		net.start("metalpipe")
		net.writeVector(pipe:getPos())
		net.writeUInt(speed/45,16)
		net.sendPVS(pipe:getPos())
		if isValid(cd.HitEntity) and hasPermission("entities.applyDamage",cd.HitEntity) then
			if cd.HitEntity:isVehicle() then
				cd.HitEntity = cd.HitEntity:getDriver()
			end
			cd.HitEntity:applyDamage(cd.HitEntity:getHealth()/3*speed,pipe,pipe,DAMAGE.CRUSH,pipe:getPos())
			timer.simple(0,function()
				if isValid(cd.HitEntity) and cd.HitEntity:isAlive() then -- Whoops, seems like something stopped us
					cd.HitEntity:applyDamage(cd.HitEntity:getHealth()/3*speed,cd.HitEntity,pipe,DAMAGE.CRUSH,pipe:getPos())
				end
			end)

		end
	end)
else -- CLIENT
	local snd
	local url = "https://kitkatkittycat.nekoweb.org/resources/metalpipe.mp3"
	local timeout_burst,timeout_count = 5,0
	retry = function()
		if timeout_count >= timeout_burst then
			error("Can't reach resource!")
		end
		timeout_count = timeout_count+1
		bass.loadURL(url,"3d noblock noplay",function(thing,code)
			if not isValid(thing) or code ~= 0 then timer.simple(5,retry)  return end -- This might spam the resource 
			thing:setFade(0,1500,true)
			snd = thing
		end)
	end
	retry()
	net.receive("metalpipe",function()
		if not isValid(snd) then return end
		local pos = net.readVector()
		local vol = math.clamp(net.readUInt(16),0,10)
		if vol ~= 0 then
			snd:setVolume(vol)
			snd:setTime(0)
		end
		snd:setPos(pos)
		snd:play()
	end)
end