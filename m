Message-Id: <200403261927.i2QJRPRo030607@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: finding the busmgr
In-Reply-To: <40637C01.3010805@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 11:28:13 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 25 Mar, Mark Knecht wrote:
> I presume this probably would matter in your Ethernet over 1394 code 
> where you expect to be hooking up to Win XP? In that case you're pretty 
> much guaranteed that there would be an existing IRM and Bus Manager when 
> you attach the Linux box to an operating bus, correct?

If the Windows box becomes IRM, all is well. If the Linux box
becomes IRM, it will not detect if the Windows box becomes bus
manager and will perform two(?) IRM functions that would be the
task of the bus manager if one is present:
- Set the force_root bit of the root node if it is CMC. This is
  hopefully harmless even if there is a bus master that does the
  same.
- If the current root is not CMC, select another node as new root
  and reset the bus. This is less harmless.
(See IEEE 1394 section 8.4.2.6.)
-- 
Stefan Richter
-=====-=-=-- --== ==-=-
http://arcgraph.de/sr/




