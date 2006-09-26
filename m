Date: Tue, 26 Sep 2006 14:44:41 -0500 (CDT)
From: Brent Casavant <bcasavan@sgi.com>
Sender: bcasavan@sgi.com
Subject: Re: video1394/raw1394 flakiness
In-Reply-To: <45197F10.2050808@s5r6.in-berlin.de>
Message-ID: <20060926143701.Y314@sgi.com>
References: <20060926112051.R314@sgi.com>
	<45197F10.2050808@s5r6.in-berlin.de>
MIME-Version: 1.0
Reply-To: Brent Casavant <bcasavan@sgi.com>
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net, coriander-devel@lists.sourceforge.net

On Tue, 26 Sep 2006, Stefan Richter wrote:

> Brent Casavant wrote:

> > If I don't follow the above recipe, coriander and libdc report
> > that they cannot allocate the necessary ISO bandwidth,
> 
> Either they miscalculate the bandwidth requirement or they did not
> release bandwidth they allocated earlier. But I don't know if this is
> the main issue, or indeed any issue at all. (It is possible to consume
> arbitrarily more bandwidth than is allocated. It's just not possible to
> consume more bandwidth than the bus provides.)

I'm guessing it's the latter if its either of those possibilities --
the bandwidth may not have been released.  The evidence which points
toward this is the need to unload and reload ohci1394.

That said, this problem occurs even on a freshly booted system the
first time coriander is run:  I need to go through the mentioned
steps even the first time.  I still need to try not having
video1394 load at boot time, by leaving the camera disconnected
and not adding the various 1394 modules to MODULES_LOADED_ON_BOOT
in /etc/sysconfig/kernel.

I find it very curious that during my reset procedure it is necessary
to delay the load of video1394 until after I've successfully operated
the camera with raw1394.  If I load it any earlier, the problems persist
-- even if video1394 is not being used by coriander.

> The patch (released in Linux 2.6.18) affects only asynchronous
> transactions and is only necessary if the link layer chip's speed is
> lower than the PHY chip's speed on the same node or if a 1394b-to-1394b
> connection is operating at less than S800. So it is indeed not relevant
> to your setup.

Makes perfect sense.

Brent

-- 
Brent Casavant                          All music is folk music.  I ain't
bcasavan@sgi.com                        never heard a horse sing a song.
Silicon Graphics, Inc.                    -- Louis Armstrong



