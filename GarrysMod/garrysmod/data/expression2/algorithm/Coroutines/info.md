# Expression 2 - [E2] Coroutines--E2 Multiprocessing

## Details

### Author

- Author: Grissess

### Publication Info

- Title: [E2] Coroutines--E2 Multiprocessing
- Date (dd-mm-yyyy): 01-11-2013
- Source: https://web.archive.org/web/20141011172228/http://www.wiremod.com:80/forum/finished-contraptions/32358-e2-coroutines-e2-multiprocessing.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: The examples do not show how to start the jobs. For that, call `Scheduler:coRun()` again and again, for example with `runOnTick(1)`. It stops by itself at 90% of the quota and goes on the next time.

This cool little snippet of code came about from a refactoring I'm making to a holodar system (which I may post later, once I get it further revised). As a holodar, the answer to when things need to update is basically as fast as possible, so I needed a way of making sure that the chip is never really underutilized while making sure that it also won't spontaneously detonate.

The secret ingredient is perf(), but that wouldn't work on its own--the whole E2 has to manage things like dealing with the addition and removal of entities from its display lists, updating positions, and creating holograms, all at the same time. perf() is only effective one on loop...

...so I made it a scheduling loop.

File: `lib-coroutine.txt`

Using the code is pretty easy, actually; you create a function which takes two table arguments--one is the routine-local state, and the other is the routine object (for easy rescheduling). An example:

File: `example.txt`

The general idea is simple; the chip can run as many concurrent coroutines as needed--each is given a local state (and can access the global state as needed) and each is scheduled cooperatively; that is to say, each routine is executed atomically.

In order to guarantee that you don't overtick the chip, each routine **should** be O(1)--that is to say, no loops. If you want to make a loop, consider using an iterator instead.

Basically, if you have a loop such as:

File: `example-loop.txt`

you can rewrite it with a coroutine iterator as:

File: `example-loop-as-coroutine.txt`

which should have the same effect, but at the maximum possible iteration speed that can be achieved without blowing up the E2. The iterator's execution function will call the internal function with the arraytable, and then remove the first element, rescheduling if the arraytable isn't empty--all your function has to worry about is operating on the first element of the array.

(Scheduler has to be given to the iterator so it can reschedule on a whim. Just as well, you have to access the first element because the iterator doesn't intrinsically know the type. I know, it's a bit dirty; I'm considering revising the interface a little bit.)

So...have fun with this library, and tell me how it works!
