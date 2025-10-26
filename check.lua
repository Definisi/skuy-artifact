local function checkArtifactVersion()
    local versionConvar = GetConvar("version", "unknown")
    local fxServerVersion = string.match(versionConvar, "v%d+%.%d+%.%d+%.(%d+)")
  
    PerformHttpRequest("https://artifacts.jgscripts.com/check?artifact=" .. fxServerVersion, function (code, data, _, errorData)
      if code ~= 200 or errorData then
        print("^1════════════════════════════════════════════════════════^0")
        print("^1[ARTIFACT CHECK] Unable to verify artifact version^0")
        print("^1════════════════════════════════════════════════════════^0")
        print("^3TIP: Enable AUTO_UPDATE in Pterodactyl Panel to get latest artifacts^0")
        return
      end
      
      if not data then return end
  
      local json = json.decode(data)
    
      if json.status == "BROKEN" then
        print("^1════════════════════════════════════════════════════════^0")
        print("^1[WARNING] FXServer artifacts version has known issues^0")
        print("^1════════════════════════════════════════════════════════^0")
        print("^0Artifact version:^3", fxServerVersion, "^0")
        print("^0Known issues:^3", json.reason, "^0")
        print("^3════════════════════════════════════════════════════════^0")
        print("^3RECOMMENDATION: Enable AUTO_UPDATE in Pterodactyl Panel^0")
        print("^3To update, set AUTO_UPDATE in your server startup^0")
        print("^1════════════════════════════════════════════════════════^0")
        return 
      end
  
      print("^2════════════════════════════════════════════════════════^0")
      print("^2[✓] Artifact version verified and safe^0")
      print("^2════════════════════════════════════════════════════════^0")
      print("^0Current artifact:^2", fxServerVersion, "^0")
      print("^0Status:^2 No known issues detected^0")
      print("^2════════════════════════════════════════════════════════^0")
      print("^3To stay updated, enable AUTO_UPDATE in Pterodactyl Panel^0")
      print("^2════════════════════════════════════════════════════════^0")
    end)
  end
  
  CreateThread(function()
    print("^3[ARTIFACT CHECK] Verifying artifact version...^0")
    checkArtifactVersion()
  end)
