Message-ID: <3F2177DF.3040005@rogers.com>
From: gaxt <gaxt@rogers.com>
MIME-Version: 1.0
Subject: Re: Firewire
References: <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725154009.GF1512@phunnypharm.org> <20030725160706.GK23196@ruvolo.net> <20030725161803.GJ1512@phunnypharm.org> <1059155483.2525.16.camel@torrey.et.myrio.com> <20030725181303.GO23196@ruvolo.net>
In-Reply-To: <20030725181303.GO23196@ruvolo.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 11:23:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Ruvolo <chris+lkml@ruvolo.net>
Cc: Torrey Hoffman <thoffman@arnor.net>, Ben Collins <bcollins@debian.org>, Sam Bromley <sbromley@cogeco.ca>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

For what it's worth to anyone:

root@localhost linux # lspci -v -s00:0f.0
00:0f.0 FireWire (IEEE 1394): Texas Instruments FireWire Controller (rev 
01) (prog-if 10 [OHCI])
         Subsystem: Ads Technologies Inc: Unknown device 0000
         Flags: bus master, medium devsel, latency 64, IRQ 5
         Memory at cfffc800 (32-bit, non-prefetchable) [size=2K]
         Memory at cfff8000 (32-bit, non-prefetchable) [size=16K]
         Capabilities: [44] Power Management version 1




