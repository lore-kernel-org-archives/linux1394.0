Message-ID: <4E018D4B.9090607@ladisch.de>
Date: Wed, 22 Jun 2011 08:35:55 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Read phy registers in tasklet
References: <4DFF9E85.1070201@gatzka.org>	<20110621100637.7e8b0017@stein>	<4E005B0D.3080703@ladisch.de>	<4E00E271.1030109@gatzka.org>
	<20110621225031.2533b3d9@stein>
In-Reply-To: <20110621225031.2533b3d9@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Jun 21 Stephan Gatzka wrote:
> > Am 21.06.2011 10:49, schrieb Clemens Ladisch:
> > > BTW:  What is the ID of this PHY, as seen by lsfirewirephy (from
> > > <http://jujuutils.googlecode.com/files/jujuutils-0.1.tar.gz>)?
> > 
> > I can't run this tool because my machine runs into death if I load
> > firewire-ohci.ko when I have a card with this new phy installed. But if
> > I read it directly from the phy inside bus_reset_tasklet I get for the PID:
> > 0x83_30_05.

Thanks; added to <http://code.google.com/p/jujuutils/wiki/PhyIds>.

> > The datasheet for the TSB82AA2B says it should be 0x83_30_03.
> 
> Let's see.
> 
> 	literature	device		product ID
> 	--------------------------------------------
> 	SGLS253B	TSB41BA3A-EP	0x833003
> 	SGLS362		TSB41BA3B-EP	0x833003
> 	SLLS678		TSB41BA3B	0x833003
> 	SLLS959A	TSB41BA3D	0x833003
> 
> Maybe 0x833005 is the ID of the D version but they forgot to update the
> data manual.

This is likely.  I've found that most TI datasheets lie about the PHY
IDs.  IIRC the only one that doesn't is the TSB41AB1 one which just says
"42XXXX". :o)

Stefan, you have a big pile of PHYs; could you find out the list of
actual IDs when you find the time?

> > The typical TI cr**.
> 
> On the other hand they publish many of their data manuals and errata
> openly, unlike many other companies.

And most of the information in there is correct.  Unlike VIA's VT6308
datasheet, which gets both vendor and product PHY IDs wrong (although
the former is an extremely silly hardware bug).


Regards,
Clemens



