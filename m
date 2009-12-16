Message-ID: <4B28BBF2.8050303@ladisch.de>
Date: Wed, 16 Dec 2009 11:52:34 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: core: allow source filter for address
	handlers
References: <4B274305.905@ladisch.de> <4B27437F.4090700@ladisch.de>
	<4B27E6E6.103@s5r6.in-berlin.de> <4B289AE7.9080308@ladisch.de>
	<4B28A2F7.6010700@s5r6.in-berlin.de>
In-Reply-To: <4B28A2F7.6010700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Stefan Richter wrote:
> firewire-core has to do it similarly like ieee1394:  Register an own
> handler for FCP_REQUEST and FCP_RESPONSE, and have one or three driver
> handler lists for FCP handlers.  Then multiplex from the core handler to
> each registered driver FCP handler.

Okay, I'll see what I can do.

> Regarding a kernel audio driver:
> 
> Device control (and hence device discovery) needs to stay in userspace
> because there are simply too many different device types.  So, the audio
> streaming kernel component in which the FFADO folks are interested in
> might end up not having to deal with FCP at all.

At the moment I'm writing a driver for my specific device (AudioFire2)
because I want to get the Firewire streaming stuff working first, and
this test driver _is_ using FCP.  (But as long as I'm testing, I'm not
too concerned about conflicts.)

A userspace/kernel device handling interface for FFADO does not exist at
the moment, and FFADO needs to be rewritten (in an unknown amount) to
support this.  I don't know if there are any plans for this and what
time this would take; it's possible that I complete a self-contained
driver for all Echo devices before FFADO + kernel driver can be made to
work.

In any case, the firedtv driver needs better FCP handling now.


Best regards,
Clemens



