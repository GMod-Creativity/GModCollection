# Expression 2 - Mandera's Global Chat

## Details

### Author

- Author: Mandera
- Steam Profile: https://steamcommunity.com/profiles/76561197982632516
- YouTube: https://www.youtube.com/@Mandera93

### Publication Info

- Title: Mandera's Global Chat
- Date (dd-mm-yyyy): 29-03-2013
- Source: https://web.archive.org/web/20150304055617/http://www.wiremod.com/forum/finished-contraptions/31647-manderas-global-chat.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The chat goes through a website of the author, so it may not work anymore.

Hi

I spent some time experimenting with the HTTP functions in E2, I got some ideas on what I could use it for and decided to make my first project with it; a global chat that connects any amount of servers' chats.
### How it works
A free web server I set up uses php and mysql to save the data sent to the site by URL. When the site is loaded either by new chat messages sent from players or without any new messages the site prints out the chat from the last 30 seconds in the same chat room. This data string is then retrieved and read by the E2 which then either speaks (with concmd(S)) or prints the new messages if the player that wrote the message isn't on the current server.
### How to use it
You simply spawn the E2, if you don't have concmd(S) enabled it will give you instructions on how to do so. If you have it enabled the GChat will connect to the chosen room.

If you want to use another room than the default one you edit the E2 code and change the value of RoomID.
### Version 2
I saw room for improvement so I decided to make another version, some of the new features:
- All the connected servers are shown when you connect to a room.
- If a server connects / disconnects a message is shown.
- If a player connects / disconnects it displays from what server he did so.
- When players chat it will show what server they are on.
- The owner of the e2 can type `.mute <player>` and `.unmute <player>`
- Having wire_expression2_concmd enabled is now required.
- If you activate PrivateMode the chat will be printed to you, to send a message you'll need to type the Prefix before your message (default ">"), and only your messages will be sent.
- Rooms -200 to 200 are public now, so if a server joins one of those, everyone in a public room will see that they did so.

Hope you'll like it!

**Mandera**

![image1](./image1.jpg)
