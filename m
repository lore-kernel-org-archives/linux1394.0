Message-ID: <46D3BC05.5020804@s5r6.in-berlin.de>
Date: Tue, 28 Aug 2007 08:09:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <200708280250.l7S2o6Qf020525@cichlid.com>
In-Reply-To: <200708280250.l7S2o6Qf020525@cichlid.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Burgess wrote:
>   Aug 27 19:39:21 cichlid kernel: firewire_core: phy config: card 0, new root=ffc1, gap_count=5
>   Aug 27 19:39:21 cichlid kernel: ieee1394: raw1394: /dev/raw1394 device initialized

In a dual stack setup, take care which low-level driver is currently
active --- firewire-ohci or ohci1394 --- and whether your application
accesses the patched or stock libraw1394.

The libraw1394 firewire-core interface should be changed to coexist with
the raw1394 interface rather than disabling it, to eliminate the latter
issue.
-- 
Stefan Richter
-=====-=-=== =--- ===--
http://arcgraph.de/sr/



