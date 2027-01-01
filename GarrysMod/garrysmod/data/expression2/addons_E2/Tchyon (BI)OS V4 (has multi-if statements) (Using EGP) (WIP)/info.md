# Expression 2 - Tchyon (BI)OS V4 (has multi-if statements) (Using EGP) (WIP)

## Details

### Author

- Author: hoyo321
- Aliases: airtaxi
- Steam Profile: https://steamcommunity.com/profiles/76561198009199929
- YouTube: https://www.youtube.com/@airtaxi
- Github: https://github.com/airtaxi

### Publication Info

- Title: Tchyon (BI)OS V4 (has multi-if statements) (Using EGP) (WIP)
- Date (dd-mm-yyyy): 25-06-2011
- Source: https://web.archive.org/web/20110808011159/http://www.wiremod.com:80/forum/finished-contraptions/26324-tchyon-bi-os-v4-has-multi-if-statements-using-egp-wip.html
- Source Accessed (dd-mm-yyyy): 01-01-2027

## Description

Samplecode:

```
#hoyo's#
new X num 0
new Y num 0
new A num 0
new Kbd str ""
new Id str "hoyo"
new PsdInput str ""
new IdInput str ""
new Psd str "tchyon4"
new KbdInput str ""
new Notepad str ""
new Length num 0
new LoadingEQ str ""
new LoadN num 0

main:
clear
setcspos 0 0
setcurpos 0 20
mov X 0
mov IdInput ""
write "누구?(ID?)"
setcspos 0 20
jmp kbdloopf

kbdloopf:
input A

if A == 13
    jmp main2
end

if A != 0
    tochar Kbd A
    setcurpos X 20
    inc X 10
    add IdInput Kbd
    write IdInput
    jmp kbdloopf
end

if A == 0
    jmp kbdloopf
end

main2:
clear
if IdInput != Id
    jmp main
end
if IdInput == Id
    mov X 0
    mov Y 0
    setcspos 0 0
    mov PsdInput ""
    write "비밀번호?(Password?)"
    setcurpos 0 20
    setcspos 0 20
    jmp kbdlooppsw
end

kbdlooppsw:
input A
if A == 13
    setcurpos 0 0
    jmp main3
end
if A != 0
    tochar Kbd A
    setcurpos X 20
    setcspos X 20
    inc X 10
    add PsdInput Kbd
    write "*"
    jmp kbdlooppsw
end
if A == 0
    jmp kbdlooppsw
end

main3:
if PsdInput != Psd
    jmp main2
end
if PsdInput == Psd
    clear
    mov X 0
    mov Y 0
    setcspos 0 0
    mov PsdInput ""
    write "인증성공!(login complete!)"
    jmp loadingbar
end

loadingbar:
wait 100
setcspos 0 20
add LoadingEQ "===="
write LoadingEQ		
inc LoadN 40
if LoadN <= 512
    jmp loadingbar
end

if LoadN > 512
    setcspos 0 0
    setcurpos 0 0
    jmp main4
end

main4:
clear
write "notepad.exe"
mov X 0
mov Y 0
jmp select

select:
input A
setcurpos 0 Y
if A == 13
    jmp confirm
end
if A != 13
    if A == 17
        if Y > 0
            inc Y -20
        end
    end
    if A == 18
        if Y < 20
            inc Y 20
        end
    end
    jmp select
end

confirm:
clear
if A == 0
    jmp notepad
end

notepad:
input A
if A > 32
   if A < 127
        inc X 10
        tochar Kbd A
        add KbdInput Kbd
        write KbdInput
        setcurpos X Y
    end
end
if A == 32
   inc X 10
   add KbdInput " "
   write KbdInput
   setcurpos X Y
end
if A == 127
    length Length KbdInput
    if Length > 0
        sub KbdInput KbdInput 
        setcspos X Y
	write " "
        setcurpos X Y
    end
    setcspos 0 Y
end
if A == 13
    mov KbdInput ""
    rand KbdInput
    inc Y 20
    mov X 0
    setcurpos X Y
    setcspos 0 Y
end
jmp notepad
```

commands:

```
new (*Name) (*Type) (*Var) = declares variables
clear = clears EGP
setcspos (*X) (*Y) = set text position
setcurpos (*X) (*Y) = set cursor position
mov (*Var name) (*Var) = set variable
write (*"text" or *Var name) = write text to text position
jmp (*block) = jump
input (*Var name) set Var to keyboard (it keeps its value until block end)
tochar (*Text Var name) (*Number Var name) = convert number to string by ASCII code
inc (*Number Var name) (*Number Var Name of *Number) = add number or number variable to first value (it could be negative number)
add (*Text Var name) (*Text Var name) = add second value text to first value text (EX.when KbdInput is "aa" and Kbd is "aaaa" then add KbdInput Kbd is makes KbdInput to "aaaaaa")
rand (*Var name) = Each Variable has its own random EGP index, it changes Variable's index
sub = (it wont done yet WORK IN PROGRESS)
length (*Number Var name) (*String Var name) = set first value to second string value's length
wait (*number millisecond) = delay code
```

if statements: Code: if Var Condition Var Conditions: Code: \<=  
\<  
\>=  
\>  
!=  
== it is OS that uses EGPv3  
Video:  
Pics:  
Expression2 code
