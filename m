Message-ID: <45B93E73.5040402@s5r6.in-berlin.de>
Date: Fri, 26 Jan 2007 00:34:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fw-transaction.h::fw_card.lock
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

struct fw_card {
	...
	spinlock_t lock; /* Take this lock when handling the lists in
			  * this struct. */
	...
}

Would be nice to have all other members of fw_card which are meant to be
protected by fw_lock listed there too.
-- 
Stefan Richter
-=====-=-=== ---= ==-=-
http://arcgraph.de/sr/



