Message-Id: <1270303312.9789.1368126939@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4BB4B12F.80600@ladisch.de> <4BB4E09C.1030704@s5r6.in-berlin.de>
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
In-Reply-To: <4BB4E09C.1030704@s5r6.in-berlin.de>
Date: Sat, 03 Apr 2010 16:01:52 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > +	if (dev->vendor == PCI_VENDOR_ID_TI) {
> ...
> > +		/* required for aPhyEnhanceEnable to work */
> > +		link_enh |= TI_LinkEnh_enab_accel;
> 
> This must not be set (or needs to be cleared) on the old TSB12LV22
> according to TI literature SLLS312.

OK, I'll add a quirk.

> We need to check all other available errata lists for LinkEnhancements
> related bugs before this can be applied.

The TSB12LV22 seems to be the only TI chip with this bug.


Regards,
Clemens



