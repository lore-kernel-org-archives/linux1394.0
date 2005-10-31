Message-ID: <43668952.6010708@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [PATCH 0/7] ieee1394 updates
References: <435B7411.3080704@s5r6.in-berlin.de>
In-Reply-To: <435B7411.3080704@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 13:17:24 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, Jody McIntyre <scjody@modernduck.com>, Dan Dennedy <dan@dennedy.org>

Hi all,

if there are no objections, I will forward the following patches to akpm 
next weekend:

[PATCH 1/7] ieee1394: fix sbp2_command_orb_inuse locking
[PATCH 2/7] ieee1394: remove sbp2's TYPE_RBC and 10byte handling
[PATCH 3/7] ieee1394: remove sbp2's tracking of device type
[PATCH 4/7] ieee1394: partial whitespace cleanup
[PATCH 5/7] ieee1394: remove version strings
[PATCH 6/7] ieee1394: consolidate kmalloc and kzalloc
[PATCH 7/7] ieee1394: remove unused macros from dv1394 and video1394

Patches 1/7...3/7 appeared on the list before, therefore I will only 
post patch 4/7...7/7. All patches are also stored at 
http://me.in-berlin.de/~s5r6/linux1394/patches/ .
-- 
Stefan Richter
-=====-=-=-= =-=- =====
http://arcgraph.de/sr/



