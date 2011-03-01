From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201103011148.p21BmEhS028695@mercury.physics.adelaide.edu.au>
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
Date: Tue, 1 Mar 2011 22:18:14 +1030 (CST)
In-Reply-To: <4D6CD7BC.9080505@ladisch.de> from "Clemens Ladisch" at Mar 01,
	2011 12:25:48 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Clemens

> > > Not committed: firewire: core: avoid allocating channels with a small
> > > number.
> > 
> > I somehow missed this patch.  What did it do?  Is "a small number" referring
> > to the channel number, or something else entirely?
> 
> <http://sourceforge.net/mailarchive/forum.php?thread_name=20110228143919.0a7cf924%40stein&forum_name=linux1394-devel>:

Awesome - thanks for that.

This could prove interesting for some of the devices I have - I've only ever
seen them operate with low channel numbers under other OSes.  One would
*assume* that they should be ok regardless of the channel number they're
told to stream on, but one never knows in this game.

One other issue is that sometimes the device itself requests a channel from
the IRM and the PC is simply told that this is the channel which must be
used.  At times these numbers constitute "low" channel numbers.  In these
cases the PC must use the correct channel.  If this channel happened to be
below 5 (a realistic possiblity) then this patch would make it rather
difficult to configure the PC accordingly I think.

Then again, this may be a moot point because this patch possibly only
affects the case where app explicitly requests the kernel assign a channel.

Regards
  jonathan



