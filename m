From: Dan Maas <dmaas@maasdigital.com>
Subject: nodemgr in linux-2.4 = broken
Message-ID: <20030326175631.A28537@morpheus>
References: <NDBBLGIKBJENLAMOLFHGMEEIBLAB.mknecht@controlnet.com> <1048713396.9511.13.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1048713396.9511.13.camel@localhost>; from dan@dennedy.org on Wed, Mar 26, 2003 at 04:16:37PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 14:57:26 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Guys, nodemgr in linux-2.4 is seriously broken. It is causing lots of
crashes when inserting/removing the ohci1394 driver. See my previous
two OOPS analyses on this list for typical cases.

I am going to test the bus-reset patch that Jim Radford recently
posted to see if it helps.

Regards,
Dan




