From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: creative zen firewire driver
Message-Id: <LCEIIHMNDMMNBIKJGOEKKECJDJAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <20030324164052.GA3847@superduper.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 14:16:16 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

It's quite possible that they used a "creative" technique when doing their
ConfigROM.  I'm wondering if you can capture a dump of the ConfigROM as the
Linux driver reads it, or see how it shows up in Device Manager on a Windows
box.

If you can get a dump of the ConfigROM, I have an SBP-2 guru over here who
could analyze it for us.

I agree that it would be highly unusual for Creative to intentionally make
something so off the wall when there's plenty of perfectly good protocols
available out there.  It's more likely that it's a mis-understanding of
1394.

Regards,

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
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Sam
Clegg
Sent: Monday, March 24, 2003 9:41 AM
To: Linux1394-Devel
Subject: Re: creative zen firewire driver


On Mon, Mar 24, 2003 at 09:03:55AM -0500, Dan Dennedy wrote:
> On Mon, 2003-03-24 at 07:04, ???????????????? ???????????????????? wrote:
> > thanks for the tip but unfortunately no such entries exist in the zen
> > device ;-( seem it is something custom from creative.
>
> Then, I won't be buying one :-/

Why would creative go to all this effort (new protocol, drivers etc.)
when they could have used sbp2?

Do they want to stop ppl using the device as a HD?
--
sam clegg
:: sam@superduper.net :: http://superduper.net/ :: PGP : D91EE369
$superduper: .signature,v 1.11 2003/03/24 15:30:23 sam Exp $




