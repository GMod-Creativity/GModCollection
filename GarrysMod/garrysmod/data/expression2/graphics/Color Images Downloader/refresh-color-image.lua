print("Color Images refreshing script loaded!\n")

function refreshColorImageFunc(ply,cmd,args) 
	print("Refreshing Color Image Data File!\n")

	url=args[1]

	if url=="" then
		url="error.jpg"
		print("No URL given, using error image!")
	else
		print("URL: "..tostring(url))
	end
	
	function callBackColorImages(contents, size)
		print(contents)
		RunConsoleCommand("say", "[color_image_done]")
	end
	
	http.Get("http://localhost/colorimages/"..tostring(url).."/", "", callBackColorImages) 
end 
 
concommand.Add("refresh_color_image", refreshColorImageFunc)
