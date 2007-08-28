Date: Tue, 28 Aug 2007 11:40:05 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708281840.l7SIe5o4028781@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>Both datasheets have the following to say about the Version register:
>  Version - OHCI 1.0 Mode ..............reads 0001 0000
>  Version - OHCI 1.1 Mode ..............reads 0001 0010
>Who knows.  Perhaps there is a random number generator built in which
>toggles Version's 2^1 bit.

It seems to be i2c programmable, perhaps my BIOS hasn't enabled something.
I have a PCI card using this chip but it's 1.0 too:

  Aug 23 17:05:39 cichlid kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[f8200000-f82007ff] Max Packet=[2048]  IR/IT contexts=[4/8]
  Aug 23 17:05:39 cichlid kernel: ohci1394: fw-host1: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[f8600000-f86007ff] Max Packet=[2048]  IR/IT contexts=[4/8]

The date code on the card is 2005 week 41, only a few weeks newer
than the motherboard. Pffft, only got it a week ago.

>What happens if you apply the following (wrong and dangerous) change?

Haven't tried that yet

test-mpeg2 and firewire_tester both crash with double-free glib malloc errors
while inside libiec61883, possibly an error from libraw1394 is being ignored.

So I'll look at that and await the driver workaround from Kristian
or maybe it's finally time for a new mb...




