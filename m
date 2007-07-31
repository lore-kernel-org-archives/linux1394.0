Message-ID: <46AF7B47.1040200@s5r6.in-berlin.de>
Date: Tue, 31 Jul 2007 20:11:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 3/6] firewire: fw-sbp2: use one Scsi_Host for all
	targets
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>	
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>	
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>	
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
	<59ad55d30707310851m12bb771dj36e22f49fb92c2f7@mail.gmail.com>
In-Reply-To: <59ad55d30707310851m12bb771dj36e22f49fb92c2f7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> Putting the host in the platform tree breaks
> the device tree and the optimization is negligible.

One side effect is that then there is one scsi_eh_* thread per driver
rather than one per target.  Well, the old case is actually the optimum
for a large userbase which has only one or zero target attached most of
the time...

> Udev rules match
> on the path through the device tree to the device (fx to make disk on
> one firewire controller have a different name or so). Making the scsi
> host a platform device breaks this.

Right, the initiator port now can't be found anymore through the parent
device relationship.  (It still could be found through a more costly
search through the firewire devices and evaluation of their attributes.)

I didn't expect any udev rule to ever need to know about the initiator
port though.  It's not that the parent device relationship would be
something for userspace to rely on anyway; that's one of the unstable
aspects of sysfs as userspace ABI.

> Is there something in th multi-LU work that requires this?

Not really.  Maybe what really drove me to do this was that I wanted to
bring the SBP-2 driver's targets and LUs closer to the SCSI stack's
targets and LUs.

We can continue to instantiate one Scsi_Host per target.
-- 
Stefan Richter
-=====-=-=== -=== =====
http://arcgraph.de/sr/



