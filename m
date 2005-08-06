Message-ID: <42F4B73B.2070107@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: another sync before 2.6.13?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  6 06:14:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

I think it would be nice to have all the latest fixes from our repo
in mainline before Linus' next release. Even the group of patches
that drop sbp2's RBC conversions should go in now IMO, although the
new sd_mod might not be as proven as our old code yet.

The sbp2 + sr_mod/sd_mod hot-unplug fix from today or a functional
equivalent would be good to have in 2.6.13 too. Also remember the
-Wno-def patch from mainline or my derivative from Thursday. Thanks
a lot,
-- 
Stefan Richter
-=====-=-=-= =--- --==-
http://arcgraph.de/sr/



