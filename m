From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 0/4] Fixes and enhancements to nosy
Message-ID: <20040924191634.GN4273@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <414750DA.7010505@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 12:18:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

> >>I also added kernel level timestamping and rewrote the packet decoding a 
> >>bit.  Could you try to check out the latest version and adjust your 
> >>changes to that code?

Mostly done.

My timestamping was to print seconds, but I like having usec as well.
I'll add seconds when I have time - I'm a bit unclear on exactly how
the timestamp gets added to the packet and need to figure it out...

I'm not sure I like the new decoding mechanism as much.  It was a lot
harder to work with than the old one and I have _no idea_ how to add
locking support (since which fields are in a lock depends on both
data_length and ext_tcode).

Anyway, patches to follow...

Jody



