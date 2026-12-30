# Expression 2 - [E2] Urban Dictionary definition & Google definition

## Details

### Author

- Author: Muhs

### Publication Info

- Title: [E2] Urban Dictionary definition & Google definition
- Date (dd-mm-yyyy): 30-01-2011
- Source: https://web.archive.org/web/20110203033216/http://www.wiremod.com/forum/finished-contraptions/24621-e2-urban-dictionary-definition-google-definition.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The websites have changed since then, so it may not work anymore.

I've been messing around with http functions recently, so I decided to share a couple things on here. These two chips let you grab a definition of a word off of Urban Dictionary or Google, without having to leave GMod.

Ex: (with Google)
```plaintext
Muhs: define banana
Muhs: any of several tropical and subtropical treelike herbs of the genus Musa having a terminal crown of large entire leaves and u
```
I trim the definitions down to 125 characters, because the chat won't go through otherwise. Also, you need to allow concmd say in order for it to work. Enter these two lines in console:
```plaintext
wire_expression2_concmd 1
wire_expression2_concmd_whitelist say
```
Please let me know if you have any suggestions/feedback!
