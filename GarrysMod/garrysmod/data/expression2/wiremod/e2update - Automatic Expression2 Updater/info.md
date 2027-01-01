# Expression 2 - e2update - Automatic Expression2 Updater

## Details

### Author

- Author: thetree

### Publication Info

- Title: e2update - Automatic Expression2 Updater
- Date (dd-mm-yyyy): 21-04-2011
- Source: https://web.archive.org/web/20110814222053/http://www.wiremod.com/forum/finished-contraptions/25642-e2update-automatic-expression2-updater.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

What is it?  
e2update is in its simplest form, an automatic updater for your E2s. Each E2 with the e2update code within can call back to the server, ask for new code, then update itself.  
This means you can release anything at one point, and add to it over time. Think of it this way, you add your code then an update changes the way it works, or worse, breaks it.  
Now you can just change one text file on 1 website, and all the E2s running your code will update when next used. Simple! How?  
Firstly you register on the e2update website, then upload your file to the server.  
You then add the base e2update code to the top of your code, changing a few variables, and you're done.  
Its all written out here in more detail: e2update - howto  
The actual Expression works by getting the script from the website, then saving over the original script in e2shared folder. It sends the author and name of the script via HTTP functions which the server side PHP interprets and spits out the relevant things. e2update -> Server -> e2update -> \*updates\* The Code:

Features:  
This runs once on startup, adding to the total operations by only 200 or so for the first execution, then dropping to only +15ops after that.  
At the moment the website has a simple User Control Pannel, where you can edit and upload your files. Its quite easy to use so shouldn't be a problem to even beginners!  
This can also be used for initial downloads, I am going to add a feature to the website so you can browse existing Expressions saved online (as long as the author gives permission).  
You will then be able to put the author/e2 name into the updater code, and it will download it for you.  
Perhaps even an EGP UI to browse, much like Toybox? If anyone would like to give me a hand with that I'd appreciate it.  
E2 box, lol. Originally Posted by WireNut's 2 people can push updates from in game and work on the same e2 in 2 separate servers. Using the Steam web browser you can update from in-game, copy pasting to the website. Multiple people can then work on 1 Expression. How can I get some of this?  
This says it all: e2update main page  
Register an account, upload, edit, done.  
I'd love to see this get used, it really is something good for the community and makes it possible to make changes even after download, months even years after release. Just a warning:  
The original e2 must be saved in the e2shared folder as it is the only folder accesible by file functions, this is where the new, updated file will be saved.  
At the moment you must refresh the code by clicking the e2 with the new code, however I think Divran is making it possible to automatically refresh the code, so it should be all auto soon. This will also make dupes with this code work without having to find the expression.  
Any problems you encounter or anything you think should be changed, please post here.  
I haven't tested it massively yet, so there may well be some bugs.  
And please, if I haven't explained someone very well, or you have a question - just ask  
thetree
