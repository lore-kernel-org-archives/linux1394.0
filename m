Message-ID: <444D31DB.50804@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net> <200604210052.40948.dan@dennedy.org>
In-Reply-To: <200604210052.40948.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 24 13:16:04 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Thursday 20 April 2006 14:32, Jens Maurer wrote:
> 
>>Stefan Richter wrote:
>>
>>>How about a helper like this?
>>>
>>>/* more efficient than "i = (i + 1) % w" */
>>>#define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while
>>>(0)
>>
>>I would rather suggest an inline function.  Macros that evaluate
>>their arguments more than once are surprising.
> 
> 
> As the maintainer, I would appreciate an updated patch using an inline 
> function. Thanks.
> 

Compiler wise, what would be the best: "static inline" or "inline"? I 
recall reading somewhere that only the "static inline" versions are 
really inlined, but I don't recall the specifics.

Pieter



