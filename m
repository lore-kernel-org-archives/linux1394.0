From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308003225.A17482@morpheus>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org> <20030308001546.A17043@morpheus> <20030308052951.GD4435@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030308052951.GD4435@phunnypharm.org>; from bcollins@debian.org on Sat, Mar 08, 2003 at 12:29:51AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 21:33:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Ben Collins (bcollins@debian.org) wrote:
> Damn. Part of another patch got in there. Please revert the ohci1394.c
> portion of rev818.

Yep, I found it, will do... It looks like some kind of Apple-specific
code got mixed in (the 'if' below was taken out in rev 818); on my
cards this sends the kernel into an infinite loop:

if (ohci->dev->vendor == PCI_VENDOR_ID_APPLE &&
    ohci->dev->device == PCI_DEVICE_ID_APPLE_UNI_N_FW) {
        int loops = 0;

        udelay(10);
        while (reg_read(ohci, OHCI1394_IntEventSet) & OHCI1394_busReset) {
                if (loops++ > 10000) {
                        hpsb_reset_bus(host, 1);
                        loops = 0;
                        DBGMSG(ohci->id, "Out of control loop, resetting");
                }
                                 
                reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
                spin_unlock_irqrestore(&ohci->event_lock, flags);
                udelay(10);
                spin_lock_irqsave(&ohci->event_lock, flags);
        }
}

Regards,
Dan



