From: Ben Collins <bcollins@debian.org>
Subject: Re: 1394 nasties on pmac G5
Message-ID: <20050624155310.GA10499@phunnypharm.org>
References: <20050623213756.67398328.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20050623213756.67398328.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 24 09:53:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, linuxppc64-dev@lists.linuxppc.org

Looks like a case where maybe some of our workarounds (byte swapping
special cases for ppc) are either not enabled for g5 as it should be, or
it is enabled when it shouldn't be.

Can you look in ohci1394, search for PCI_VENDOR_ID_APPLE, inside the block
that should be getting used for big-endian. It does some byte-swap
settings, specially for Uni North chipsets. Try force enabling or
disabling that block (depending on whether that G5 matches the
vendor/device combination in that block). See if that fixes things.

If it is matching the vendor/device id, but the work around isn't needed
for G5, we need some way of detecting that, but the likely case is that
there's a new vendor/device id in the G5 that needs this workaround
aswell, in which case a patch adding those in the check would be
appreciated.

Sucks, I have a G5 with MacOSX that I got for my wife. She wont let me
play with it though :)


Thanks


On Thu, Jun 23, 2005 at 09:37:56PM -0700, Andrew Morton wrote:
> 
> Just noticed this coming out on the G5 at boot time:
> 
> usb 4-2: new full speed USB device using ohci_hcd and address 2
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> EXT3-fs: mounted filesystem with ordered data mode.
> kjournald starting.  Commit interval 5 seconds
> Freeing unused kernel memory: 228k freed
> hub 4-2:1.0: USB hub found
> hub 4-2:1.0: 3 ports detected
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> usb 4-3: new full speed USB device using ohci_hcd and address 3
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> input: USB HID v1.11 Keyboard [05ac:1000] on usb-0001:02:0b.0-3
> input: USB HID v1.11 Mouse [05ac:1000] on usb-0001:02:0b.0-3
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> usb 1-4.3: new low speed USB device using ehci_hcd and address 5
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ieee1394: Stopping reset loop for IRM sanity
> 
> It's with Linus's tree as-per a few hours from now.  I don't recall seeing
> that before.  Is it unexpected?
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



