Subject: 1394 over 802
From: "James H. Cloos Jr." <cloos@jhcloos.com>
Message-ID: <m365uogfop.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 23 13:06:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

How much work would be required to add 1394 over 802 support to linux?

I suspect transparent bridging can be done in userspace using
libraw1394 and PF_PACKET, SOCK_RAW sockets, yes?

But I'd also like to be able to treat a gigE as though it were an S800
capable 1394 interface, and a fastE as though it were an S100 capable
1394 interface.  (Even though only supporting S100 is probably not
allowed by the 1394 specs....)  For that I anticipate a kernel driver
is necessary.

It would also be interesting to supprt 1394 over lo.  That should
have some useful debuging applications.

It would also be a way of allowing uml to have pseudo 1394 interfaces
which could appear to have anything connected.

Has anyone looked into doing this?

-JimC




