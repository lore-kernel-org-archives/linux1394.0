Message-Id: <200403030016.i230GtoV019963@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
In-Reply-To: <20040302231603.GA1078@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 16:31:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  2 Mar, Ben Collins wrote:
> If you want to support that chip specifically for this case, and a
> VENDOR_ID an DEVICE_ID checking in ohci_initialize.

Short answer: Absolutely. :-)

Long answer: This is exactly what I've already prepared on my two
machines (with different adapters that are not affected), however
I want definitive word from the users that max_rec=0xa i.e.
max_packet=2048 is correct before submitting the patch. And I also
would like to know if the variant with re-ordered register reads/
writes fixes it. (Read max_rec after link-on.)

[One of the persons that brought that problem up (in 2003),
Volker Kuhlmann, has been very helpful and expert but he does
not own a device to test this anymore. The other two persons that
recently came up with the problem have not yet answered my inquiry
whether 2048 works. I realize now that it was not a good strategy
to dig the very old 512 byte workaround out and then ask if the
probably correct value of 2048 also works... I guess it does
since newer revs of the chip do so.]

The code could be extremely trivial.

        /* Now get our max packet size */
        buf = reg_read(ohci, OHCI1394_BusOptions);
        ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
        if (ohci->max_packet_size == 2 &&
            ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
            ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
                PRINT(KERN_INFO, ohci->id, "VT6306 r46 workaround");
                ohci->max_packet_size = 2048;
                reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
        }

Don't apply this. Sorry for the noise, it's hardly worth it.
-- 
Stefan Richter
-=====-=-=-- --== ---==
http://arcgraph.de/sr/




