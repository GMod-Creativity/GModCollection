# Expression 2 - [E2][Library] Async VDFParser

## Details

### Author

- Author: ILOVEPIE

### Publication Info

- Title: [E2][Library] Async VDFParser
- Date (dd-mm-yyyy): 31-07-2012
- Source: https://web.archive.org/web/20130211101450/http://www.wiremod.com/forum/finished-contraptions/30297-e2-library-async-vdfparser.html
- Source Accessed (dd-mm-yyyy): 29-12-2026

## Description

> GModCollection Comment: There is also a small code to test it: `vdfparser-test.txt`. The line to import it is `#include "vdfparser"`.

**ILOVEPIE'S ASYNCHRONOUS VDF PARSER**

**WARNING:** This parser is written in e2, it is very well optimized but there is a problem with expression2 and large strings, if you choose to use this on a large VDF file such as the TF2 Item Schema it **WILL** cause at least a 1 second long connection error, this will not crash the server but it will annoy people.

So without further ado:

**Q: What is VDF?**

A: [WebAPI/VDF - Official TF2 Wiki](https://wiki.teamfortress.com/wiki/WebAPI/VDF)

**Q: What does it do?**

A: It converts Valve Data Format files such as the tf2 item schema used by the game into a hierarchy of e2 tables containing the values in the VDF.

**Q: How long does it take to convert a VDF file?**

A: It depends upon the size of the file. The TF2 Item Schema takes longer than an hour because of how large it is.

**Q: Is there any VDF feature this does not support?**

A: Yes, this does not support unquoted keys (no escape characters supported yet either) like valve's parser does, however unquoted keys are rare in VDF files and you are unlikely to come across any, however this will be added to the parser soon.

**Q: How do I import this?**

A: `#import "vdfparser"` at the top of your e2 below the @persist and stuff

**Q: Documentation?**

A:
- `canParseVDF()` - can parsing be started or is it finished.
- `AString:parseVDF()` - parse the VDF string AString
- `getParsedVDF()` - get the resulting table-set once the parsing is done
### Other Notes
`_PARENT_TABLE` - this key references the table that contains this table in the table-set
