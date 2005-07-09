From: randy_dunlap <rdunlap@xenotime.net>
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
Message-Id: <20050709104424.3c1c3178.rdunlap@xenotime.net>
In-Reply-To: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de>
References: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 10:45:25 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 9 Jul 2005 19:16:23 +0200 (CEST) Stefan Richter wrote:

| Update to 2.6.13's refrigerator calls. Required to insert linux1394's
| trunk into the mainline kernel pre-release. Patch is derived from commit
| 3e1d1d28d99dabe63c64f7f40f1ca1d646de1f73, author Christoph Lameter
| <christoph@lameter.com>, 25 Jun 2005.
| 
| Warning: This breaks linux1394's compatibility with Linux 2.6.11 and
| 2.6.12 at source level.


<rant on> // not directed at Stefan personally

You realize that no other in-kernel-tree subsystem tries to maintain
2.6.* source level compatibility, right?

And that no other in-kernel-tree subsystem tries to support
out-of-tree drivers the way that linux1394 does, right?
(e.g., CONFIG_IEEE1394_FULL_API or whatever it is called)

And that no other kernel subsystem uses SVN for maintaining
patches that are not yet submitted...
However, I wouldn't want to push git for that either.

Has anyone considered using quilt and a patch-series for
maintaining pending patches?

linux1394 really needs to stay more current with mainline
kernel development (yes, that's just one person's opinion).

It's not clear whether sbp2 is maintained or orphaned, but
the only IEEE1394 devices that I have are a hard drive and
a DVD+/-RW, so I'm willing to try and help out...

---
~Randy



