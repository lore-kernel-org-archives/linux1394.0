Date: Sun, 25 Nov 2007 22:41:37 -0500
From: Alec Berryman <alec@thened.net>
Subject: Re: External firewire drive dies with "rejecting I/O to offline
	device"
Message-ID: <20071126034137.GA24021@thened.net>
References: <20071112010031.GA28878@thened.net>
	<4745EEB3.9090205@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4745EEB3.9090205@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter on 2007-11-22 22:03:47 +0100:

> Alec Berryman wrote on 2007-11-12:
> > I got a Fantom 500GB USB/Firewire external hard drive the other day and
> > am having problems with the device dying and rejecting I/O, especially
> > under heavy activity.
> >
> > I don't have these problems under Windows or FreeBSD doing similar
> > tasks, so I don't think it's the firewire card or drive.
>
> Did you test the other OSs on the very same PC?

Yes.  In particular, I did a lot of sustained read/write under FreeBSD
7.0-BETA2 and had no problems.

> > I can't tell
> > if the drive has a fan, but I see the same behavior when it's cold or
> > warm to the touch.  Additionally, if I let the drive spin down, then
> > start heavy I/O, I don't see any change in behavior.
> >
> > Using either Ubuntu 7.04/feisty's 2.6.20-15 kernel (amd64) and Debian
> > testing's 2.6.21 kernel (amd64), which use the old ieee1394/sbp2 combo,
> > the device dies and there are messages about "rejecting I/O to dead
> > device".  When I `modprobe sbp2 serialize_io=1`, the problem goes away
> > and everything works fine.
>
> serialize_io=1 is per se the right thing to do because serilaize_io=0
> has several bugs which are visible on some setups.  However, specifying
> serialize_io=1 when manually loading sbp2 shouldn't do anything because
> that's already the default.  Unless your modprobe.conf contains
> different unsafe parameters, which it shouldn't.

I did further testing after sending the message, and it doesn't look
like serialize_io was making a difference after all - still dies/rejects
IO - but it just takes longer to trigger it, for whatever reason.

I also plugged it in via USB (case has both connectors) and got the same
die/reject behavior.

> I don't remember to have seen a similar report.  Looks like the SBP-2
> bridge chip repeats a response of an already finished transaction.  I
> have no idea why; it shouldn't do this.
>
> Since you have Windows, download the Prolific firmware upload utility
> and check whether (a) it's a Prolific bridge chip in the enclosure and
> if so, (b) whether it has an up-to-date firmware.

Unfortunately, none of the firmware utilities linked on the wiki,
including the Prolific one, recognize the drive as having their
firmware.

The warrenty period is coming to an end, and especially after finding
that it doesn't reliably work under USB in Linux, either, I'm going to
return the drive and stay away from Fantom in the future.  Thanks for
your help.



