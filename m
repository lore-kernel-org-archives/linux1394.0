Message-ID: <4C499E2B.7060604@s5r6.in-berlin.de>
Date: Fri, 23 Jul 2010 15:50:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Alternatives to fw_update_config_rom in libraw1394
References: <201007042145.32888.freddie@witherden.org>
	<4C321A0C.3000808@s5r6.in-berlin.de>
	<4C321A68.2050804@s5r6.in-berlin.de>
	<201007051927.31746.freddie@witherden.org>
In-Reply-To: <201007051927.31746.freddie@witherden.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Freddie Witherden <freddie@witherden.org>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Freddie Witherden wrote on 2010-07-05:
> [As an aside: it may be worth updating the existing implementation of 
> raw1394_update_config_rom() when using the firewire-core backend to return 
> something other than -1; this is given as "1 (failure) if the version is 
> incorrect" in the documentation. Consequently both CSR updating utilities will 
> complain about an incorrect version as opposed to an unknown error (and so do 
> not go on to check `errno'). ]

The situation is alas messier than that:

The current API documentation makes it sound as if 0 (success), -1
(failure), and -2 (failure) may be the only return values.  But the
actual behaviour is:

[old stack]
  - Success: ret = 0, errno = random
  - Failure:
      - handle == NULL: ret = -1, errno = EINVAL
      - wrong ROM version: ret = -1, errno = unchanged
      - ROM image too big: ret = -2, errno = unchanged
      - write() to /dev/raw1394 failed, e.g. out-of-kernel-memory or
        other issues: ret = -8, errno = some value from kernel or libc

[new stack]
  - Always: ret = -1, errno = ENOSYS

The failure modes of an invalid handle or a too big ROM image can be
easily avoided by the client.  A write() failure should never happen.

I may be wrong with the two "errno = unchanged" cases; these could
possibly be also "errno = random" due to libraw1394 calling libc.

Does anybody have an idea how to clean up this mess?
-- 
Stefan Richter
-=====-==-=- -=== =-===
http://arcgraph.de/sr/



