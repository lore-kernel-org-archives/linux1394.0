From: Ben Collins <bcollins@debian.org>
Subject: Re: ROM generation check in nodemgr
Message-ID: <20050502020759.GC21367@phunnypharm.org>
References: <4274EE6F.40203@s5r6.in-berlin.de> <42750404.3000800@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42750404.3000800@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  1 20:34:20 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The problem to me would seem to be the disk, since it is changing the sbp2
unit directories (or adding them once it detects a disk spun up) without
changing the generation.

> I still have to figure out whether it's the disk's, the host adapter's, 
> or our fault. If it is the disk's fault, the best strategy would IMO be 
> to rescan if the generation has changed _or_ if no driver was previously 
> bound to the node. (This would only fail for devices with more than one 
> unit which add one unit after another to the ROM but do not update the 
> generation. Hopefully only a theoretic case.)
> -- 
> Stefan Richter
> -=====-=-=-= -=-= ----=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: NEC IT Guy Games.
> Get your fingers limbered up and give it your best shot. 4 great events, 4
> opportunities to win big! Highest score wins.NEC IT Guy Games. Play to
> win an NEC 61 plasma display. Visit http://www.necitguy.com/?r=20
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



