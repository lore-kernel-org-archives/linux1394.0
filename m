From: Ben Collins <bcollins@debian.org>
Subject: Re: Dual Host Adapters - No Go
Message-ID: <20040402192211.GI13168@phunnypharm.org>
References: <1080927709.6534.1.camel@mosor.internal.metacarta.com>
Mime-Version: 1.0
In-Reply-To: <1080927709.6534.1.camel@mosor.internal.metacarta.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  2 11:32:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith Baker <syzygy@pubnix.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 02, 2004 at 12:41:47PM -0500, Keith Baker wrote:
> I was the guy having problems with an OHCI controller on a DEC Alpha.  I
> wanted to figure out if it was the card or the alpha/card combo.  I have
> used the device (sbp2 dual disk controller) quite happily on the OHCI 
> controller of my Sound Blaster Audigy.  I moved the second (TI based 
> belkin) controller card to the same system as my Audigy, I expected to 
> just find two busses instead of one.  The second (TI OHCI) card doesn't 
> even seem to do a thing (it is in LSPCI, but not even listed as a host 
> in /proc/bus/iee1394/devices.  I just see the Sound Blaster OHCI.  I 
> searched for anything about dual host adapters not working and only 
> found references to multiple host adapters on one card which were 
> supported.  I'm going to try enabling debugging in my kernel...  but I 
> wanted to see if anyone had any ideas.
> ---------------------------------------------
> I'm running 2.4.24 with ohci1394
> ---------------------------------------------
> dmesg:
> ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
> ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[5]  MMIO=[febfe800-febfefff]  Max 
> Packet=[2048]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00023c00210558df]


Try adding some debug to the ohci_initialize stuff to see if it is even
getting called. If it isn't, then it's a PCI problem, not an OHCI-1394
one (since PCI is responsible for calling back the to PCI drivers when a
device matches).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



