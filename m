From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Still EXPERIMENTAL?
Message-Id: <LCEIIHMNDMMNBIKJGOEKGEPFDDAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <20021021224613.GW536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 16:05:03 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Erik Andersen <andersen@codepoet.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Oh....I also have a RH7 laptop and a VST OHCI cardbus card.....same "send me
your patch and test instructions" offer applies....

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
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
Collins
Sent: Monday, October 21, 2002 4:46 PM
To: Erik Andersen
Cc: Stefan Richter; linux1394-devel@lists.sourceforge.net
Subject: Re: Still EXPERIMENTAL?


On Mon, Oct 21, 2002 at 04:42:28PM -0600, Erik Andersen wrote:
> On Tue Oct 22, 2002 at 12:37:32AM +0200, Stefan Richter wrote:
> > Another, more specific issue: Cardbus 1394 cards are not fully
> > functional yet. Well, their functionality is actually a superset
> > of that of PCI 1394 cards already (hotplug insertion works), but
> > suspend/resume and hot ejection can bring the whole system down.
>
> Seconded.  I have certainly seen my Cardbus 1394 cards
> lock up the whole system on resume.

I have a CardBus OHCI firewire card. Problem is, I have no machine to
put it in.

Besides that, I've never see any patches relating to this. I'd love for
cardbus support to be in the kernel, but it seems everyone wants to rely
on the ohci1394_cb stuff, and so nothing ever gets back to us.

--
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/


-------------------------------------------------------
This sf.net emial is sponsored by: Influence the future
of  Java(TM) technology. Join the Java Community
Process(SM) (JCP(SM)) program now.
http://ad.doubleclick.net/clk;4699841;7576298;k?http://www.sun.com/javavote
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




