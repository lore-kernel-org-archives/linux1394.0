From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: PL-3507 IDE HDD box not identified
In-Reply-To: <42EB329D.8070805@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.60.0507301630390.25179@kepler.fjfi.cvut.cz>
References: <Pine.LNX.4.60.0507300329530.22325@kepler.fjfi.cvut.cz>
 <42EB329D.8070805@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 30 07:39:07 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, 30 Jul 2005, Stefan Richter wrote:
> Martin Drab wrote:
> > I have an USB/FW IDE HDD box (Aluminum UE350A to be specific) which uses
> > Prolific PL-3507 chip and it is not properly identified when connected over
> > FireWire (USB works). When plugged it results in this (with
> > 2.6.13-rc3-git4):
... 
> > [  468.319516] ieee1394: unsolicited response packet received - no tlabel
> > match
> 
> This single unsolicited response shortly after a bus reset may
> indeed be unsolicited. When the local node is IRM, it issues a
> broadcast write request announcing the broadcast channel. Some
> devices respond to broadcast writes even though IEEE 1394 forbids
> it. Anyway, this is not related to the login failure but I thought
> I mention it anyway.

OK, thanks for the clarification.

> > [  468.320498] scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> > [  491.122594] ieee1394: sbp2: Error logging into SBP-2 device - login
> > timed-out
> > [  491.122919] sbp2: probe of 0050770e000000a0-0 failed with error -16
... 
> The "Error logging into SBP-2 device" is resposible for the unit
> not being added as a disk device.
... 
> Many PL-3507 based products contain bad firmware. Check whether
> yours has a chip revision whose firmware can be updated and try get
> hold of the contained firmware's revision number versus the latest
> availabe Prolific firmware's revision number.

OK, so I did. Updated from original 2003.06.06.237 to the latest 
2004.12.09.200 and now it works perfectly. Thanks a lot.

I just originally thought it may be a problem somewhere in Linux driver, 
because (as I forgot to mention) it worked with Windows even with the 
original firmware.

> > P.S.: Please CC me on answers, since I'm not subscribed.
> It would be polite to subscribe.

Of course, sorry for the inconvenience. I'm subscribed now.

Thanks again,
Martin.



