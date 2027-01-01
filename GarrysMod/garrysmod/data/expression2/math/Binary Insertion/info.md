# Expression 2 - Binary Insertion

## Details

### Author

- Author: uke94

### Publication Info

- Title: Binary Insertion
- Date (dd-mm-yyyy): 04-02-2015
- Source: https://web.archive.org/web/20150429043424/http://www.wiremod.com/forum/finished-contraptions/34030-binary-insertion.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

Im just trying to get my own A\* E2 done. And I've read alot in the e2's here to learn. And I maybe I just didn't read enough but I tought of a way to get rid of the Array:minIndex() and came up with this small algorithm which inserts a number at the right index to maintain a sorted array and has a better performance. Then you can just take the last or first element of this array instead of using Array:minIndex() all the time (which has worse performance but is executed in lua). Its just derived from the Binary_search_algorithm Maybe this is already out of context for you but im referring to this threads: Techni's A\* PathFinder A\* pathfinding with the Cronoid pathfinder Mk 3 In case you can use it somehow(for demonstration just write a number in chat except 0 and watch the array with the debugger):
