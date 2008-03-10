Date: Mon, 10 Mar 2008 12:52:31 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080310115231.GA10136@netgate.macqel>
References: <20080309220225.GA3411@netgate.macqel>
	<47D460BB.8050705@php-site.de>
	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
MIME-Version: 1.0
In-Reply-To: <20080310113241.GA9998@netgate.macqel>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Matthias =?iso-8859-1?Q?H=E4nel?= <matthias@php-site.de>, linux1394-devel@lists.sourceforge.net

Hi Stephan and Matthias,

On Mon, Mar 10, 2008 at 12:32:41PM +0100, I wrote:
[...]
> 01:04.0 FireWire (IEEE 1394): Agere Systems FW323 (rev 61)
> 
> I will try with a different one and let you know.

I now tried with another linux box (not the one where it should work :))
whose motherboard has a
08:03.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev c0)

and coriander works perfectly at 400 Mbps through the two GOF repeaters.

I'll still gladly test changes to make the FW323 work also if possible.

Philippe



