Date: Mon, 27 Aug 2007 19:59:39 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708280259.l7S2xd2L017990@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>Andrew, relax.  I've got a "FireWire (IEEE 1394): VIA Technologies, Inc.
>IEEE 1394 Host Controller (rev 80)" like you reported in your initial
>post.  This revision says it is OHCI 1.10.  But I haven't actually tried
>dual buffer mode on it yet, which AFAIU is the OHCI 1.10 feature that
>the new stack currently wants.

Hmmmm. dmesg with juju for my rev 80 on the motherboard says:

Aug 27 19:39:21 cichlid kernel: firewire_ohci: Added fw-ohci device 0000:00:07.0, OHCI version 1.0
                                                                                               ^^^

>I've also got three "FireWire (IEEE 1394): VIA Technologies, Inc. IEEE
>1394 Host Controller (rev 46)".  They all are OHCI 1.0.  And an older
>card with NEC chip here is OHCI 1.0 too.

>A somewhat costly way to ensure that a card is OHCI 1.1 compliant or
>(and) has a TI link layer controller is to get a 1394b card.  ;-)

I'll hang on until I get a little further with the libraw-juju.
Thanks for the info




