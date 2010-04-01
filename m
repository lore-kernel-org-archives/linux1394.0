Message-ID: <4BB4E09C.1030704@s5r6.in-berlin.de>
Date: Thu, 01 Apr 2010 20:06:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
References: <4BB4B12F.80600@ladisch.de>
In-Reply-To: <4BB4B12F.80600@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> +	if (dev->vendor == PCI_VENDOR_ID_TI) {
...
> +		/* required for aPhyEnhanceEnable to work */
> +		link_enh |= TI_LinkEnh_enab_accel;

This must not be set (or needs to be cleared) on the old TSB12LV22
according to TI literature SLLS312.  We need to check all other
available errata lists for LinkEnhancements related bugs before this can
be applied.
-- 
Stefan Richter
-=====-==-=- -=-- ----=
http://arcgraph.de/sr/



