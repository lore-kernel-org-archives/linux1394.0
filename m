Message-Id: <200412291722.iBTHLxAq025185@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: robustness of nodemgr and sbp2 WRT bus resets
In-Reply-To: <41D2C7D5.3090301@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 09:23:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> I could imagine a few countermeasures:
> 
> 1. Parallelize nodemgr's scanning of nodes,
...  or
> 2. at least optimize its serial scanning.
...
> 3. Try to fetch config ROMs in block reads first. Only use quadlet reads
>     if block reads fail.
...
> 4. Optimize nodemgr's IRM functions.

5. If nodes without ROM or without anything in the ROM after the
   bus info block is encountered, schedule another try to read
   the ROM.

> I consider working on it but would very much appreciate any opinions and 
> experiences.
-- 
Stefan Richter
-=====-=-=-- ==-- ===-=
http://arcgraph.de/sr/




