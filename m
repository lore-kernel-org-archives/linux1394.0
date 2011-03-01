Message-ID: <4D6CEB3B.5040603@ladisch.de>
Date: Tue, 01 Mar 2011 13:48:59 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
References: <201103011148.p21BmEhS028695@mercury.physics.adelaide.edu.au>
In-Reply-To: <201103011148.p21BmEhS028695@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> > > > firewire: core: avoid allocating channels with a small number
> 
> This could prove interesting for some of the devices I have - I've only ever
> seen them operate with low channel numbers under other OSes.  One would
> *assume* that they should be ok regardless of the channel number they're
> told to stream on, but one never knows in this game.

There are very few devices/applications that use a fixed channel number,
but bugs regarding the maximum channel number seem to be quite common;
there's a five-bit restriction in the published DICE firmware errata
list, and the old firmware in my Echo device has the same bug.

> One other issue is that sometimes the device itself requests a channel from
> the IRM and the PC is simply told that this is the channel which must be
> used.  At times these numbers constitute "low" channel numbers.  In these
> cases the PC must use the correct channel.  If this channel happened to be
> below 5 (a realistic possiblity) then this patch would make it rather
> difficult to configure the PC accordingly I think.
> 
> Then again, this may be a moot point because this patch possibly only
> affects the case where app explicitly requests the kernel assign a channel.

Yes; this function is used only by applications that want to allocate
channels for themselves, and only by applications that use the Juju API.


Regards,
Clemens



