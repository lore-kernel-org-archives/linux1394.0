Date: Fri, 8 Sep 2006 01:55:24 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] ieee1394: ohci1394: endianess bug in verbose debug log
Message-ID: <tkrat.e9e9aee005df0fb6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>, Ben Collins <bcollins@ubuntu.com>, linux-kernel <linux-kernel@vger.kernel.org>

This fixes a debug macro on some big endian machines.  Related code is
touched up too to make it harder to introduce such bugs in the future.

 - ieee1394: ohci1394: fix endianess bug in debug message
 - ieee1394: ohci1394: more obvious endianess handling

Wolfgang, could you test and send an ACK?  The tlabel in each "Packet
received from node" message should match that of the previous "Packet
sent to node" line.  Example of a wrong log:
http://www.wolfgangpfeiffer.com/disable-irm.kern.log.when.fw.disk.is.switched.on.txt
The received tlabel was always 48 on this Apple AluBook 5,8.
-- 
Stefan Richter
-=====-=-==- =--= -=---
http://arcgraph.de/sr/




