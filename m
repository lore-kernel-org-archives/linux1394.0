Subject: Re: CSR1212 Image generation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200307071021.14323.fgretief@sun.ac.za>
References: <200306301023.58702.fgretief@sun.ac.za>
	<200307031050.45572.fgretief@sun.ac.za>
	<1057282959.26642.8254.camel@stevek> 
	<200307071021.14323.fgretief@sun.ac.za>
Message-Id: <1057604287.6045.8402.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 11:59:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-07-07 at 01:21, Francois Retief wrote:
> Hello Steve, 
> 
[snip]
> I grabbed SVN 990 from the website and tested the ROM generation stuff.  I 
> have to report that the algorithm has a major flaw.  The current algorithm 
> assume that offset values for leafs and directories can be negative.   IEEE 
> 1212 uses only 24-bit unsigned values.  

Actually, the algorithm is not supposed to create negative offsets at
all.  The *_create_flat_list routine should recalculate the offset when
it passes over a leaf or directory that has been moved from the middle
of the layout list to the end because it was referenced a second time. 
I can only guess that multiply referenced keyvals are not getting moved
to the end as they should.

Could you send your test code?  I'd like to see the negative offset
problem in action.

I just realized that there is a different major flaw in the
*_create_flat_list routine in that it'll leave holes (rather than
negative offsets if things worked correctly) if a leaf or directory is
referenced in multiple directories.

> 
> I used my previous work and modified the algorithm to fix the problem. During 
> the flat-list layout, a keyval is now first removed from the layout list 
> before it is inserted at the tail.    As a result, one cannot construct the 
> flat list _and_ assign keyval offsets in the same loop.  I had to split the 
> layout generation and offset assignment into different loops.   

That may be the only way to get around the "hole" problem with my
algorithm.  I'll take a closer look at by tomorrow and probably just
drop it in.

> 
> I also added code to optimize the extended key entries.  I tested the code for 
> different kinds of tree layouts.  Especially trees with multiple pointers to 
> the same keyval was tested (the cause of the negative offsets previously).
> 
> Next I have to test the parser code.  Attached to the email is the files I 
> have changed.   There is still some more tests I want to do, so expect an 
> update later this week (if I can get the time ;-)
> 

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




