From: "David W. Kletzli Jr." <kletzli@comcast.net>
Subject: Re: Toshiba Satellite 5105 Support
References: <20040314194044.71922.qmail@web21407.mail.yahoo.com> <20040314195646.GA6174@phunnypharm.org>
In-Reply-To: <20040314195646.GA6174@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200403152041.33785.kletzli@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 15 18:21:26 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Secure Z <securez1984@yahoo.com>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

There is no BIOS on that laptop.  It is pure ACPI, as are all the newer 
Toshibas.  That's probably the root of the problem.

One of these days, I'll come up for air long enough to trace this out...

Dave

On Sunday 14 March 2004 14:56, Ben Collins wrote:
> On Sun, Mar 14, 2004 at 11:40:44AM -0800, Secure Z wrote:
> > Ben,
> >
> > Support for the 1394a TI chipset, TSB43AB22/A, still
> > does not work with the latest kernels. The external
> > firewire disk ADS Technologies DLX-185 works fine on
> > WinXP on the other bootable side of the same laptop.
> >
> > ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
> > MMIO=[30000800-30000fff]  Max Packet=[65536]
>
> I keep reminding people that this is not a driver problem, IMO. Look at
> these values. The registers are obviously filled with bogus info. I
> think Toshiba laptops have the worst BIOS in all of creation. Talk to
> Toshiba about what needs to be done (special for their laptop) so that
> Firewire will be working correctly. We can incorporate whatever
> workaround is needed, but until someone coughs up some information, we
> can't do a damn thing but guess.




