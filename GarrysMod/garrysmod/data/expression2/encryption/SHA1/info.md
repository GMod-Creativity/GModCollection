# Expression 2 - SHA1 in E2

## Details

### Author

- Author: leet jeep sklz

### Publication Info

- Title: SHA1 in E2
- Date (dd-mm-yyyy): 27-06-2010
- Source: https://web.archive.org/web/20100630120258/http://www.wiremod.com:80/forum/finished-contraptions/21037-sha1-e2.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: Change `"abc 123"` in the code to your own text. SHA1 is old, so do not use it for real security.

### What is it?
I've implemented the SHA1 algorithm in E2. There is no reason for this, you may not ask "Why?".

The code takes about 5 seconds to run, you input a string and it prints the digest.
```plaintext
Example input: "abc 123"
Example output: "e2d0a343442ba7bd2c0537659a05e61668575f2b"
```
### About the code
~900 lines

E2 lacks a lot of features that are necessary to implement SHA1 (in particular: INTEGERS, integers, and integers), so I had to implement them myself using "pseudofunctions", an idea I stole from pt :: daedalus. There are a couple of pseudofunctions near the top of the code for adding, XORing, bit shifting, and so on.

The code isn't fast. I have no doubt one of you E2 gurus could rewrite it to run in a 10th of the time. There are a huge number of possible optimizations, but I can't be bothered to do them.

Due to the use of floating point numbers for things like array indexing, there may be rounding errors which mess everything up if the input is very large.

I seriously doubt this code will be of use to anyone, but if it is, I'd love to hear.
