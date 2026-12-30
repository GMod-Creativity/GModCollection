# Expression 2 - Another E2 Calculator

## Details

### Author

- Author: -HP-

### Publication Info

- Title: Another E2 Calculator
- Date (dd-mm-yyyy): 23-10-2009
- Source: https://web.archive.org/web/20100630083618/http://www.wiremod.com/forum/finished-contraptions/15388-another-e2-calculator.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

Just another E2 Calculator? Nah...

Title says it all. It's just another Expression 2 expression parser, but this one is, at least in my opinion, better than all the other calculators. Why? It has lots of operators, it has functions like sin(x) and it supports implicit multiplication. It can also use both radians and degrees, you can change this with `.angunit <radians/degrees>`.

Please note, the operator precedence and associativity might not be correct, if you are getting any errors in the result, please let me know.

Another thing to note is that if you use a wrong amount of parameters for a function/operator, it does not always cause an error. Instead, it might only give an incorrect solution.

### How it works

If you've no idea what [post-fix notation/RPN](https://en.wikipedia.org/wiki/Reverse_Polish_notation) is, you're pretty screwed, because that's basically what this is.

The first thing it does is that it splits the input up, and parses it character by character. I know this part can be done better, but what the heck. It turns the raw input into an array of tokens, like {"sin", "(", "45", ")"}.

The next step is the [shunting-yard algorithm](https://en.wikipedia.org/wiki/Shunting-yard_algorithm), that turns the input into post-fix notation.

The last step parses the RPN and turns it into a result.

### How to use it

Basically, just spawn it (and make sure `wire_expression2_concmd` is enabled) and start saying `.calc <expression>`

Example:

```plaintext
-HP-: .calc 1+2**int(log10(10-2)-1)+max(0,10-1.5 2**int(log10(10-2))-1)
-HP-: [Calc] Result: 20

-HP-: .calc sin(45)
-HP-: [Calc] Result: 0.70710678118655
-HP-: .angunit radians
-HP-: [Calc] Angle unit: radians
-HP-: .calc sin(45)
-HP-: [Calc] Result: 0.85090352453412
```

### Operators

```plaintext
+    Addition
-    Subtraction/Negation
*    Multiplication
/    Division
%    Modulo
&    Bitwise and
|    Bitwise or
^    Bitwise xor
**   Exponential function (same as ^ in E2)
~    Bitwise not
!    Factorial
<<   Bitwise shift left
>>   Bitwise shift right
(    Left parenthesis (duh)
)    Right parenthesis (yeah, really)
,    Argument separator for functions (i.e. round(5.34,1))
```

### Functions

(most of them should be self-explanatory)

```plaintext
sin     sin(x)
asin    asin(x)
sinh    sinh(x)
tan     tan(x)
tanh    tanh(x)
atan    atan(x)
cos     cos(x)
cosh    cosh(x)
acos    acos(x)
abs     abs(x)
log     logx(y)
root    rootx(y) - root x of y
sqrt    sqrt(x)
int     int(x)
min     min(x,y)
max     max(x,y)
round   round(x,y) - rounds x to y decimal places
ceil    ceil(x,y) - see round
floor   floor(x,y) - see round
```
