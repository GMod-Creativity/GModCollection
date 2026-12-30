# Expression 2 - String printer

## Details

### Author

- Author: Magos Mechanicus

### Publication Info

- Title: String printer
- Date (dd-mm-yyyy): 06-01-2009
- Source: https://web.archive.org/web/20110827184040/http://www.wiremod.com:80/forum/finished-contraptions/7736-string-printer.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: It goes to the next line by itself when the text is too long. The part "How to use" is the author's own explanation from the code.
>
> - `Screen`: the wirelink of the console screen
> - `String`: the text
> - `Clear`: clear the screen
> - `Tcolour` and `Bgcolour`: the color of the text and the background

So this far I've been releasing this scattershot all over, but I see it's been getting some use in other contraptions and thought a dedicated topic might be in order so it's more easily found. It's my string printer expression in its fourth iteration, now taking advantage of my writeString() function to speed printing further. Not much else has changed - input colour sanitizing works a bit differently now, because writeString() does some of that for me.

### How to use

By Magos Mechanicus

When using this, please make sure not to use both Conprint and Print at the same time.

- Conprint is for continuously updating the screen to show only the current input string.
- Print is for printing strings sequentially, one under the other.

Together they can mess each other up, and I can only sanitize them so much.
