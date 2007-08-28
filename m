Date: Mon, 27 Aug 2007 20:05:05 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708280305.l7S355QL008267@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>The rev 46 chips is actually called VT6306.  This is a link layer
>controller chip without PHY chip, i.e. always comes with a PHY chip
>(typically 3-port PHY from TI, alternatively a 2-port PHY from VIA; I
>don't know if there are other 1394a PHY manufacturers).

>The rev 80 chip is a VT6307, according to the data sheet of the
>motherboard on which I got it.  There is a sticker on the chip which is
>too difficult to remove without disassembling the PC.  The VT6307 is an
>integrated LLC + 2-port PHY which seems to be quite popular among
>motherboard manufacturers.

I got my flashlight and looked and mine is a 6307 that reports
as rev 80 yet the juju driver misidentifies it as OHCI 1.0




