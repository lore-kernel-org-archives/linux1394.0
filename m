Subject: Re: optic fiber repeaters support status
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <20080310115231.GA10136@netgate.macqel>
References: <20080309220225.GA3411@netgate.macqel>
	<47D460BB.8050705@php-site.de> <20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
Date: Mon, 10 Mar 2008 22:38:04 +0900
Message-Id: <1205156284.6030.63.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hello Philippe,

On Mon, 2008-03-10 at 12:52 +0100, Philippe De Muyter wrote:
> Hi Stephan and Matthias,
> 
> On Mon, Mar 10, 2008 at 12:32:41PM +0100, I wrote:
> [...]
> > 01:04.0 FireWire (IEEE 1394): Agere Systems FW323 (rev 61)
> > 
> > I will try with a different one and let you know.
> 
> I now tried with another linux box (not the one where it should work :))
> whose motherboard has a
> 08:03.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev c0)
> 
> and coriander works perfectly at 400 Mbps through the two GOF repeaters.

Do you use the same version of libdc1394/coriander on both boxes? The
way devices are probed on the bus changed in libdc1394 2.0.x and can
lead to 3 sec hangs with some cameras. It is not impossible that the hub
is triggering a similar issue.

-- 
Damien 高原 Douxchamps
Assistant Professor, Image Processing Laboratory, NAIST
http://damien.douxchamps.net/





