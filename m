From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Still EXPERIMENTAL?
Message-Id: <LCEIIHMNDMMNBIKJGOEKIEPJDDAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <20021021231752.GA536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 18:19:03 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben,

I understand the turnaround time issue.  My offer was to give bus analyzer
feedback to the developers since everybody seems to be developing without
one.  It's a nifty tool and I applaud all of you for getting this far
without it.

One thing about the IRM issue brought up by Steve K.  I took a look at the
status of the Linux stack as reported on my 3A the other day.  The Linux
stack (stock compiled with the video option enabled in the kernel
config..patch circa high 500s) didn't show up as an IRM.  This could
possibly be the issue that the Canon XL guy was having.

Again, my respectful plea as a 1394/Linux advocate is to make sure the node
taxonomy as stated in the 1995 spec, at least up to IRM-capable, is honored,
including the ability To Be or Not To Be root.  I know there are bits an
pieces around, but I haven't seen them all in the stock driver.  Until
they're there and they work, as far as I'm concerned, it's still
EXPERIMENTAL.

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
Sent: Monday, October 21, 2002 5:18 PM
To: Matt Pujol
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Still EXPERIMENTAL?


> One other point, I know the bus reset stuff is difficult to debug.  I've
> offered this in the past and will offer it again - I have access to a 3A
> analyzer, an old Sony DV cam, and as many LSI SBP-2 bridges as a man could
> ever want.  I'd be glad to compile test patches and feed back the bus
> traces.  Another thing I can do is compare the Linux action to Win2K.
> Although comparisons to Microsoft are flame-fodder, when it comes to 1394,
> they've done a very good job working with the industry to get close to
> something that works.

Thanks for the offer. I'd love you take you up on it, but the
development cycle for something like this is so that it makes it really
non-trivial to do. Once I get coding on something, having to send a
blind patch to someone else and wait 5 minutes to 24 hours for a reply,
is not good at all. Not only does it take so durn long, but you lose
train of thought and have to refigure everything you were thinking the
time before.

As for your bus reset handling, I'll add it to my todo list. Now that
2.5 is getting more solid and less dynamic, I'm in full swing to start
our development turn-up. Now's a good a time as any to do this.

For anyone else, I've conceded that maybe my small world of stableness
with ieee1394 isn't enough to call it stable :)


Ben

--
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/




