From: Ben Collins <bcollins@debian.org>
Subject: Switch to using sk_buff's for packets
Message-ID: <20040311162159.GG29512@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 08:57:14 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm about to start working on making use of sk_buff's (like the network
uses) for our packets.

This will have several advantages. First off is the standard lifetime
handling is well defined. We can also make use of the well defined
sharing and cloning features (ref counts and shared data) aswell as the
queuing and such.

This will be gradual at first. Eventually, I think it will help the
eth1394 driver since it wont have to convert between skb's and packet
struct's.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



