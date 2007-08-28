Message-ID: <46D3B91B.4070905@s5r6.in-berlin.de>
Date: Tue, 28 Aug 2007 07:56:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <200708280305.l7S355QL008267@cichlid.com>
In-Reply-To: <200708280305.l7S355QL008267@cichlid.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Burgess wrote:
> I got my flashlight and looked and mine is a 6307 that reports
> as rev 80 yet the juju driver misidentifies it as OHCI 1.0

Here:

05:04.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 80)

Aug 27 20:03:56 stein firewire_ohci: Added fw-ohci device 0000:05:04.0,
OHCI version 1.10

I peeled the sticker off.  The chip is labeled
VT6307
0603CD TAIWAN
2HA1044420
-- 
Stefan Richter
-=====-=-=== =--- ===--
http://arcgraph.de/sr/



