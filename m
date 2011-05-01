Date: Sun, 1 May 2011 21:09:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: sbp2: octlet AT payloads can be stack-allocated
Message-ID: <20110501210933.386061b6@stein>
In-Reply-To: <20110501210642.0119e2d5@stein>
References: <20110501210642.0119e2d5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

On May 01 Stefan Richter wrote:
> By the way, I checked all of my SBP-2 devices today for their ORB_size:
> The two devices of mine that do support > 2 TiB media size --- both are
> OXUF936QSE devices --- show ORB_size = 9.  One old OXFW911 device shows
> ORB_size = 0.  All others, including varios Oxsemi, LSI, and TI bridges,

and one Prolific bridge with a firmware from MacPower,

> show ORB_size = 8.  The 9 and 8 quadlets ORB_size happen to match
> exactly 5 SBP-2 command ORB header quadlets plus the maximum CDB size of
> 16 or 12 bytes, respectively.
-- 
Stefan Richter
-=====-==-== -=-= ----=
http://arcgraph.de/sr/



