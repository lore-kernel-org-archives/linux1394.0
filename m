From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Still EXPERIMENTAL?
Message-Id: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <20021021223919.GV536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 16:05:02 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Ben...as I mentioned in the post, I'm liasoning for a LUG'er.  I'll
let him complain to RH himself.

But to add to the thread a little more...It's been one of my consultations
to this group, since the time of Pirker, that compliant bus reset handling
is key to having a driver stack that plays well.  I don't see that this is
really progressing.  The fact that the Linux driver can't even figure out
who should be cyclemaster means that it's still experimental - in my book at
least.

And to answer the "well if you care so much about it, then fix it"
response...I've spent my spare time in the last couple of weeks browsing the
code to see if there's a nifty place to add some patching.  From my reading,
there's really not a central location to register bus resets and handle
post-bus rest IRM/cyclemaster functions.  That kind of bothers me.  I
refrain from making references to pasta, but the bus reset handling is
rather circuitous.

Also, enabling or disabling the nodemanager at will seems to me to be
contradictory to what 1394 is all about.  I know that folks doing research
have special needs and just want to suck some video from a digital cam and
don't care to muck with all this nodemanager nonsense.  But if you're going
mainstream 1394, you can't just toss this functionality out.

One other point, I know the bus reset stuff is difficult to debug.  I've
offered this in the past and will offer it again - I have access to a 3A
analyzer, an old Sony DV cam, and as many LSI SBP-2 bridges as a man could
ever want.  I'd be glad to compile test patches and feed back the bus
traces.  Another thing I can do is compare the Linux action to Win2K.
Although comparisons to Microsoft are flame-fodder, when it comes to 1394,
they've done a very good job working with the industry to get close to
something that works.

Best Regards,

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: Ben Collins [mailto:bcollins@debian.org]
Sent: Monday, October 21, 2002 4:39 PM
To: Matt Pujol
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Still EXPERIMENTAL?


On Mon, Oct 21, 2002 at 04:35:45PM -0600, Matt Pujol wrote:
> If you read the posting I recently submitted concerning the operation of
the
> ohci driver in the RedHat 8.0 distribution, I'd say it's still somewhat
> experimental.

RH8.0 is using a 2.4.18 kernel. I can't make them upgrade to the much
more stable 2.4.19 (or SVN) code, so I can't help that problem. Send the
problem report to RH so they can make an errata for the issue.

--
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/




