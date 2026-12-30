# Expression 2 - [E2] Chat Hangman

## Details

### Author

- Author: adeeda

### Publication Info

- Title: [E2] Chat Hangman
- Date (dd-mm-yyyy): 11-10-2009
- Source: https://web.archive.org/web/20100714102012/http://www.wiremod.com:80/forum/finished-contraptions/15099-e2-chat-hangman.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

[Update]

After taking the time to actually fix it (the E2 was real picky where I had my persists, for some reason), this Chat Hangman chip finally works. Someone can win by guessing the last letter, or the whole word. It reminds the server every minute without activity that the game is still going on. It's pretty thorough, I hope.

[/update]

Inspired by StinkyJoe's [Guess the Word E2](https://web.archive.org/web/2012/http://www.wiremod.com/forum/contraptions-saves/14978-e2-guess-word-d.html), I created a hangman game played in chat. I think I worked out all the kinks, but give me a ring if you found a bug of some sort.

It's easy to use; just say `/word` followed by a word, e.g. `/word cupcake`, and it will start the game with your chosen word. Any other player can say a single letter in chat to guess, and if they get a letter right they get a point. If someone says the word in chat, they get 5 points. At any time, you can use the `/word` command to restart the game with a different word.

It uses a chat delay system to avoid chat spam filters, so if your server has an abnormally picky spam stopper (read: above one second), change the value of ChatDelay (in the last line of `if(first)`) to 2000 or 3000 (for 2 or 3 seconds respectively).

I hold no responsibility for any bans on account of spam or improper word usage.

You need to have run `wire_expression2_concmd 1` in your console in order for this to work.
