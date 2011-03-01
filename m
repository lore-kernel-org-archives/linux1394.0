Date: Tue, 1 Mar 2011 15:33:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
Message-ID: <20110301153300.76e966f8@stein>
In-Reply-To: <201103011148.p21BmEhS028695@mercury.physics.adelaide.edu.au>
References: <4D6CD7BC.9080505@ladisch.de>
	<201103011148.p21BmEhS028695@mercury.physics.adelaide.edu.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 01 Jonathan Woithe wrote:
> This could prove interesting for some of the devices I have - I've only ever
> seen them operate with low channel numbers under other OSes.  One would
> *assume* that they should be ok regardless of the channel number they're
> told to stream on, but one never knows in this game.
> 
> One other issue is that sometimes the device itself requests a channel from
> the IRM and the PC is simply told that this is the channel which must be
> used.  At times these numbers constitute "low" channel numbers.  In these
> cases the PC must use the correct channel.  If this channel happened to be
> below 5 (a realistic possiblity) then this patch would make it rather
> difficult to configure the PC accordingly I think.
> 
> Then again, this may be a moot point because this patch possibly only
> affects the case where app explicitly requests the kernel assign a channel.

With or without this patch, programs which are aware of such firmware
issues can omit unwanted channels from the
fw_cdev_allocate_iso_resource.channels bitmask.  The patch just changes
the search order for a free channel out of those which are whitelisted in
this channels mask.

So, the patch affects the case where a program sets channels = ~0 or
similarly broad.

libraw1394's raw1394_channel_modify() uses this function too but always
only sets a single bit in fw_cdev_allocate_iso_resource.channels.  Hence
its operation would remain unchanged.

[Anyway; firewire-core's scope IMO ends with providing an accessor to the
respective IRM registers.  Avoidance or preference of certain channels,
if desired for one or another reason, needs to be wired up elsewhere.]
-- 
Stefan Richter
-=====-==-== --== ----=
http://arcgraph.de/sr/



