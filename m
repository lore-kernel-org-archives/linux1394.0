Message-ID: <44480415.10601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net>
In-Reply-To: <4447FDD2.70806@gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 20 15:00:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Maurer <Jens.Maurer@gmx.net>
Cc: Pieter Palmers <pieterp@joow.be>, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Jens Maurer wrote:
> Stefan Richter wrote:
>> How about a helper like this?
>>
>> /* more efficient than "i = (i + 1) % w" */
>> #define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while (0)
> 
> I would rather suggest an inline function.  Macros that evaluate
> their arguments more than once are surprising.

Yes, of course. I wasn't sure though whether casts between different 
types of (i) may get in the way.

(The four places where INCR_AND_WRAP would occur won't have side effects 
of this kind though. Moreover, the capitalized name indicates that it is 
a preprocessor macro rather than a function, this should be cautioning 
enough for future editions of the code.)

[...other interesting facts cut off...]
-- 
Stefan Richter
-=====-=-==- -=-- =-=--
http://arcgraph.de/sr/



