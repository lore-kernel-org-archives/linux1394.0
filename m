Message-ID: <45565C0C.6010308@s5r6.in-berlin.de>
Date: Sun, 12 Nov 2006 00:26:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
References: <4551ECE4.2050003@s5r6.in-berlin.de>	<1163048592.7847.16.camel@pisces.mit.edu>	<200611092127.25974.dan@dennedy.org>	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>	<20061111141533.78f0bf5a.billfink@mindspring.com>	<45563E5D.7030707@s5r6.in-berlin.de>	<20061111170556.b1964599.billfink@mindspring.com>
	<20061111171745.5d311b31.billfink@mindspring.com>
In-Reply-To: <20061111171745.5d311b31.billfink@mindspring.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Damien Douxchamps <damien@douxchamps.net>, David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Bill Fink wrote:
>> I don't remember all the gory internal details anymore.  Basically
>> xine acceses /dev/dv1394/0 directly as follows:
>>
>> 	xine -p /dev/dv1394/0#demux:rawdv
>>
>> I believe the code it uses may be part of the libffmpeg project,
>> which is used by a fair number of audio/video apps.

OK, so dvgrab could be used as a drop-in replacement, although this
setup adds a few prerequisites to userspace of course.

> P.S.  The last time I tried the pipe of dvgrab to xine trick, it either
>       didn't work at all or the display would freeze after a short
>       while.  Having xine access dv1394 directly worked much better.

Do you remember which kernel interface you used then? dvgrab1 + dv1394,
dvgrab1 + the obsolete iso API of libraw1394, or dvgrab2 +
libiec61883/rawiso? In any case, I'm afraid the latter received far less
field testing than dv1394 so far.

[BTW I don't want to push things out of the kernel for the fun of it.
It's just that dv1394 has its price in the maintenance and support
departments. For example, the less of a variety of internal interfaces
we have in the driver stack, the better the chance that one day users
may eject FireWire CardBus cards without crashing Linux. But of course
as long as the userspace replacements aren't ready (or are they now?),
we can't rip out the old stuff.]
-- 
Stefan Richter
-=====-=-==- =-== -=-==
http://arcgraph.de/sr/



