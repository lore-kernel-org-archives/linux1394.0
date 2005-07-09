From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
Message-ID: <20050709192633.GM29099@phunnypharm.org>
References: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de> <20050709104424.3c1c3178.rdunlap@xenotime.net>
Mime-Version: 1.0
In-Reply-To: <20050709104424.3c1c3178.rdunlap@xenotime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 12:27:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: randy_dunlap <rdunlap@xenotime.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

> You realize that no other in-kernel-tree subsystem tries to maintain
> 2.6.* source level compatibility, right?

And for the record, we are not trying to retain any sort of source level
compatability other than retaining our own API. Working with the latest
kernel and dumping support for older kernels is what we have always done.

I ask you to show one line of code in our tree that attempts to keep
compatibility with older kernel versions.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



