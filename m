In-Reply-To: <1093659871.2704.28.camel@dell>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de> <1093092764.7775.10.camel@localhost>  <1093115156.7714.69.camel@localhost> <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost> <1093474942.10287.5.camel@localhost> <1093659871.2704.28.camel@dell>
Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <39A7C262-F8D7-11D8-AAA4-00039303BE58@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: OXFW 911 Dual IDE problem
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 28 02:48:02 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andreas Klauer <Andreas.Klauer@metamorpher.de>, Patric <pakar@imperialnet.org>, Steve Kinneberg <kberg@pobox.com>

On Aug 28, Steve Kinneberg wrote:
> The ConfigROM dump posted by Adreas has a single unit directory that
> contains information for both drives.  That unit directory has 2
> Dependent Info (key id 0x14) [...]
...as opposed to separate unit directories for each physical unit.

When multi-unit support was added to sbp2 in the kernel 2.4 days,
there were two development steps, supporting two different types
of multi-unit config ROMs at last. Is one of the two types broken
in the 2.6 drivers, or do we see a third type here?
-- 
Stefan Richter
http://arcgraph.de/sr/




