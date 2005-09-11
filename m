From: Jan De Luyck <lkml@kcore.org>
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org> <431B8C00.1000008@s5r6.in-berlin.de>
In-Reply-To: <431B8C00.1000008@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200509111552.27448.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 11 07:03:08 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>

On Monday 05 September 2005 02:06, Stefan Richter wrote:
> "hdparm -tT /dev/sdX" should show about 23 MByte/s with modern 3.5"
> FireWire harddisks at S400 under Linux.

precious:/home/devilkin# hdparm -tT /dev/sda

/dev/sda:
 Timing cached reads:   1472 MB in  2.00 seconds = 735.01 MB/sec
 Timing buffered disk reads:   32 MB in  3.08 seconds =  10.39 MB/sec

like.. Slow ;p

This is with serialize_io=1

Jan
-- 
Women professionals do tend to over-compensate.
		-- Dr. Elizabeth Dehaver, "Where No Man Has Gone Before",
		   stardate 1312.9.




