Message-ID: <4CC53303.9050704@ladisch.de>
Date: Mon, 25 Oct 2010 09:34:27 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: fix TI TSB82AA2 regression since 2.6.35
References: <tkrat.e62242bd924b1d5b@s5r6.in-berlin.de>
	<4CC40EC3.6080406@s5r6.in-berlin.de>
In-Reply-To: <4CC40EC3.6080406@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens, how significant was "fix up configuration of TI chips" for
> Dawicontrol cards?

Actually not significant at all in practice, because the enab_accel
and enab_unfair bits (the former of which _is_ set in the EEPROM) can
have an effect only if the EEPROM also sets programPhyEnable (which it
does not), and that bit can only be set by writing to the EEPROM.  The
FIFO setting is already at 1.7 KB.

> And what subsystem ID and subsystem vendor ID do they show
> in particular?

PCI: 12345678
OUI: 000000


Regards,
Clemens



