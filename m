Message-Id: <200502150834.j1F8YpkW025146@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Why are firewire writes significantly slower?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 00:35:39 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> ... but better check this too.

PS2:
Or write to a block device instead of files, thus avoid filesystem
effects entirely. The block device should belong to an unmounted
partition that is located at the same cylinders in all tests.
-- 
Stefan Richter
-=====-=-=-= --=- -====
http://arcgraph.de/sr/




