Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030620052423.GA948@phunnypharm.org>
References: <1055961041.6044.7069.camel@stevek>
	<20030619025352.GZ542@hopper.phunnypharm.org>
	<1055997099.1363.110.camel@dell>
	<20030619122925.GA542@hopper.phunnypharm.org>
	<1056041774.6045.7118.camel@stevek>
	<20030619155611.GE542@hopper.phunnypharm.org>
	<1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	<20030620003513.GO542@hopper.phunnypharm.org>
	<1056076964.1363.177.camel@dell>  <20030620052423.GA948@phunnypharm.org>
Message-Id: <1056145869.6045.7247.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 14:52:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

I have a couple of questions about using the exact same code files for
both user space and kernel space.  One is logistical and the other is
technical.

1. How will the user space code be distributed?  I assume that at some
point it will get wrapped up into a tar ball with autoconf and friends.
If so, won't that make it hard to keep the same source files in both the
kernel and the tar ball?

2. This one's a bit more complicated and harder to describe.  I can see
potential usage of the csr1212 code to be used by bus code that exists
completely in kernel space, completely in user space, or in both kernel
and user space; Linux 1394 meets the latter criteria.

Because of this, I'm not sure how to maintain the Config ROM tree in a
manner that is easily accessible to both kernel and user space,
particularly with the same code.  What I envisioned happening is that
the tree of keyvals would be the master copy of the Config ROM
information and if a driver modified the tree (addition or removal), it
would notify the core bus code, and the core bus code would re-generate
the Config ROM image and issue a bus reset (or equivalent for non-1394
busses).

I can see solving the kernel space only and kernel/user space access
with a different libcsr1212 implementation that would be akin to
libraw1394 and raw1394.  Unfortunately, that leaves out a user space
only bus implementation.

Do you have any ideas about this?

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




