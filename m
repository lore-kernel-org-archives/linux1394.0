From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: image capture and hubs
Message-Id: <LCEIIHMNDMMNBIKJGOEKGEJDDMAA.matt.pujol@lsil.com>
MIME-Version: 1.0
In-Reply-To: <200306191510.48364.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 15:30:18 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov, Bill Fink <billfink@mindspring.com>
Cc: mattp@lsil.com, linux1394-devel@lists.sourceforge.net

Hi Dan,

Somehow or other, you're gonna have to set the root hold off bit in the PHY
that's in the Linux box.  This is best done by sending a phy config packet
with the local node's ID and the RHB set and then causing a bus reset.  I
think these steps are all possible thru the raw library interface.

In the topology you describe, the Linux machine is the only device on the
bus that is capable of sending cycle start packets.  Without them, you won't
get any isoc traffic and no images to capture.

Good Luck,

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
From: Dan Christian [mailto:Daniel.A.Christian@NASA.gov]
Sent: Thursday, June 19, 2003 4:11 PM
To: Bill Fink
Cc: mattp@lsil.com; linux1394-devel@lists.sourceforge.net
Subject: Re: image capture and hubs


I tried this, but it usually reconfigures the same way.  The hub is the
"root".  About one in ten times, it comes up with one of the cameras as
root ( image capture still doesn't work).

This is an embedded system.  Even if it did reconfigure right some of
the time, it still wouldn't be good enough.  I need to be able to
configure it right every time.

The only way that I got Linux to be the root was to unplug everything
else.  As soon as I plug in the hub, something else becomes root.

-Dan

On Wednesday 18 June 2003 18:17, Bill Fink wrote:
> Hi Dan,
>
> Yeah, I've run into the same type of problem and also noticed there's
> no longer an "attempt-root" parameter.  In my case I was able to
> workaround the problem by using gscanbus to do a bus reset which
> then put the Linux OHCI-1394 node at the top of the tree, and then
> my dv1394 device (a Sony DV media converter) would work once more.




