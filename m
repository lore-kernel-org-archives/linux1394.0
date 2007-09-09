From: "Yuval Dafni" <yuval.d@slyde-tech.com>
Subject: RE: a problem with power pc
Date: Sun, 9 Sep 2007 08:58:46 +0300
MIME-Version: 1.0
In-Reply-To: <46E18AA0.9050104@s5r6.in-berlin.de>
Message-ID: <ADCFC53EB0E64C67A6FA6C3ED82FD46F.MAI@mail.livedns.co.il>
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,
Thanks for the help. My problem is solved and it actually was something
totally different:
It wasn't a matter of PowerPc vs Intel, but rather a matter of two different
firewire cards, the difference was GUID. Apparently when a new GUID is
connected, Windows Xp (which is where my host runs) pops up a "Found New
Hardware" screen.  I probably pressed "cancel" on such screen, and from that
point on, Windows didn't notify the host app that a new card is connected.
The pop up screen showed up again after reset or something...

Yuval.

-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de] 
Sent: Friday, September 07, 2007 8:30 PM
To: Yuval Dafni
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: a problem with power pc

Yuval Dafni wrote:
> When the card is on the Intel desktop, the identification works fine, when
> it's on the Power Pc - it fails.
> 
> When I look at the sniffer outputs - they look different. However, the rom
> on the card looks identical in both cases.(I set it via
> raw1394_update_config_rom( ) )

AFAIK the ROM image must be provided as big endian binary.  If you look
at the image without endianess conversion and it looks the same to the
i386 as to the PPC, then that's wrong.

Also, ohci1394 updates the ROM image in a way which lets external
devices see bogus wrong contents while the update is performed.  This
has been implemented properly in the alternative firewire-ohci driver
(new in Linux 2.6.22) but won't be fixed in ohci1394 anymore unless some
kind soul implements the fix for us.

> I also get:
> 
> "ieee1394: hpsb_update_config_rom() is deprecate"

Yes, it is deprecated in the kernel.  Alas nobody wrote a libraw1394
counterpart to raw1394's RAW1394_REQ_MODIFY_ROM yet, which is preferable
to RAW1394_REQ_UPDATE_ROM (but as yet totally untested).

Since libraw1394 doesn't support RAW1394_REQ_MODIFY_ROM yet,
RAW1394_REQ_UPDATE_ROM alias raw1394_update_config_rom() is not yet
deprecated in libraw1394.  %-|

> And:
> 
> "ieee1394: Failed to generate Configuration ROM image for host 0"

Strange.  Here is the code which prints the error:

drivers/ieee1394/highlevel.c::highlevel_add_host()

  if (host->update_config_rom && hpsb_update_config_rom_image(host) < 0)
      HPSB_ERR("Failed to generate Configuration ROM image for host "
               "%s-%d", hl->name, host->id);

But the only occasion on which hpsb_update_config_rom_image(host)
returns non-zero is if host->update_config_rom == 0.  It could be a race
condition with drivers/ieee1394/hosts.c::delayed_reset_bus() which
clears update_config_rom, but I find that quite unlikely.
-- 
Stefan Richter
-=====-=-=== =--= --===
http://arcgraph.de/sr/








