Message-Id: <200305042319.h44NJpxF001362@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 hotplugging
In-Reply-To: <20030504223403.GG679@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  4 16:21:08 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Sounds like a race condition for module load. Time between a module
> being loaded and it's symbols being considered in ksyms?

I just noticed that I downgraded modutils by a system update #-|.
Could have been a long gone bug.
-- 
Stefan Richter
-=====-=--== -=-= --=-=
http://arcgraph.de/sr/




