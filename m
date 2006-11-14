Message-ID: <455A2139.3000208@s5r6.in-berlin.de>
Date: Tue, 14 Nov 2006 21:04:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<4556E887.7050906@s5r6.in-berlin.de>
	<20061113010305.8863d079.billfink@mindspring.com>
	<200611140034.50234.dan@dennedy.org>
In-Reply-To: <200611140034.50234.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Bill Fink <billfink@mindspring.com>, linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Sunday 12 November 2006 22:03, Bill Fink wrote:
>> On Sun, 12 Nov 2006, Stefan Richter wrote:
...
>> From an
>> oldtime UNIX person who still holds to its early principles of
>> simplicity and modularity, the file semantics of dv1394 are very
>> appealing since you can just test or record DV data by something
>> as simple as:
>>
>> 	cat /dev/dv1394/0 > foo.dv

Fine, except that there is one thing in this picture which isn't simple:
The kernel.

>> There are certainly reasons for having more sophisticated user
>> interfaces, but I don't see any compelling reason for removing
>> the simple and very useful user interface in the process.

OK, I understand that.

> good point. I suppose being one of the dv1394 developers, there are advanced 
> capabilities of dv1394 that are no longer as obvious or difficult to setup 
> after the 2.6 changes. Sometimes, I see that as a bigger loss than it 
> actually is.

Is dv1394 still carrying all the functionality which can't be used
anymore after the procfs interface went away?

> Then, as a side issue, when trying to support users dv1394, 
> there are major usability problems due to the convention of numbers in the 
> device filenames and their weak mapping to physical connectors. These factors 
> have also contributed to the devaluing of dv1394. 

Yes, this is part of what I meant when I said that dv1394 is only easier
in certain simple cases.

>>> AFAIU the role of libffmpeg in this scenario is merely to read a DV
>>> file.
...
> actually, ffmpeg/libavformat has direct support for dv1394 including usage of 
> mmap.

This puts the affair into a new light.

...
> dv1394 is not such a great 
> implementation that connects 1394 concepts to the unix design. For example, a 
> dv1394 device file maps to a particular bus, but with more than one interface 
> in the system, it is not at all clear to a user to which interface or 
> connectors "0" refers.

Is it the same "0" as in "/sys/bus/ieee1394/devices/fw-host0"? If so,
the card's EUI-64 could be retrieved from .../fw-host*/host_id/guid. Of
course this isn't something for the user but rather for an udev script
or the like. But maybe dv1394 itself could be modified to help udev
create better named files and symlinks.

What was the subject of this thread again? :-)

...
> I think the question is... is dv1394 enough of a nuisance at the moment to 
> warrant this patch? I suppose if it's working good enough now and not 
> requiring much maintenance by the linux kernel and 1394 teams, we should just 
> leave it as is. Maybe we are too eager to cleanup.
> 
> The last time I used it on kernel 2.6.17,7, it worked fine in its basic 
> capability.
> Stefan, are you annoyed by it? 
> I am only annoyed by it from an application support perspective and that is 
> slowly going away.

Not annoyed, but maybe somewhat afraid. (Fear of the unknown. :-)

 - We have one open bug which is directly attributed to dv1394:
http://bugzilla.kernel.org/show_bug.cgi?id=7121 (NULL pointer
dereference in dv1394_remove_host when FireWire card was ejected)

 - We have the task to implement suspend and resume for the driver
stack. ohci1394 itself suspends and resumes OK now but next we have to
look into the 1394 core and into each high-level driver.

 - Generally, the presence of dv1394 is a potential burden on
maintenance of ohci1394 because of their close ties. The same has to be
said about video1394.

None of these issues mean that we /have/ to remove dv1394. When I posted
the RFC I expected it to be painless. But from Bill's and your
explanation, it isn't as easy as I thought.

Should I modify this patch, or do we simply drop it? We could defer the
removal indefinitely, but we should more actively communicate that there
are now preferred alternatives to many of dv1394's uses.


[ BTW, one of the things that I like to do next is to fully document the
APIs within the driver stack --- functions, hooks, data structures. Not
because I want to facilitate new kernel driver developments around the
stack (these times are long over) but rather to get a better picture of
what we have, actually to be able to more easily change = fix what we
have. If and when I get around to analyze the interface between dv1394
and ohci1394 I will see what goes away earlier: My drive to go through
with it, or my fear of dealing with these parts of the driver stack. :-) ]
-- 
Stefan Richter
-=====-=-==- =-== -===-
http://arcgraph.de/sr/



