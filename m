Message-ID: <444D4D67.6040001@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net> <200604210052.40948.dan@dennedy.org> <444D31DB.50804@joow.be>
In-Reply-To: <444D31DB.50804@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 24 15:15:16 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Compiler wise, what would be the best: "static inline" or "inline"? I 
> recall reading somewhere that only the "static inline" versions are 
> really inlined, but I don't recall the specifics.

Better use "static inline". Define it in a header file if the function 
is to be used in several c files, or define it in a c file if it is to 
be used in only this one c file.

Different compilers have different rules for "inline", "static inline", 
"extern inline". Here is how gcc handles it: 
http://gcc.gnu.org/onlinedocs/gcc-4.1.0/gcc/Inline.html
If you write "inline" alone, gcc will always produce a standalone 
version of the function besides its inlined incarnations. And "extern 
inline"'s effects are too obscure to bother with. Furthermore, "static 
inline" is the only variant for which gcc behaves like ISO C99.
-- 
Stefan Richter
-=====-=-==- -=-- ==---
http://arcgraph.de/sr/



