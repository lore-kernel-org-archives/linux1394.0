Message-Id: <200507091902.j69J2N5Y005614@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
In-Reply-To: <20050709104424.3c1c3178.rdunlap@xenotime.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 12:03:21 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: rdunlap@xenotime.net

randy_dunlap wrote:
> On Sat, 9 Jul 2005 19:16:23 +0200 (CEST) Stefan Richter wrote:
> | Warning: This breaks linux1394's compatibility with Linux 2.6.11 and
> | 2.6.12 at source level.
...
> You realize that no other in-kernel-tree subsystem tries to maintain
> 2.6.* source level compatibility, right?

I don't know what the other subsystem developers do. And I am personally
not trying to maintain anything. I merely added the above comment to my
patch so that advanced users are able to figure out which single svn
revisions to revert if they want to run a brand-new IEEE 1394 subsystem
on top of a stable kernel, or on top of the kernel of their choice
anyway.

> And that no other in-kernel-tree subsystem tries to support
> out-of-tree drivers the way that linux1394 does, right?
> (e.g., CONFIG_IEEE1394_FULL_API or whatever it is called)

Many out-of-tree projects greatly contributed to Linux' IEEE 1394
subsystem in various ways. I as a linux1394 user cannot thank these
people enough and I wish that they stay interested and keep up the great
work.

That said, I know about the arguments against stable in-kernel APIs and
against support for external drivers and acknowledge the validity of
these arguments.
-- 
Stefan Richter
-=====-=-=-= -=== -=--=
http://arcgraph.de/sr/




