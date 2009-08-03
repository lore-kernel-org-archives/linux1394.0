Date: Mon, 3 Aug 2009 10:49:17 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Speaking of Nosy
Message-ID: <20090803144916.GA3913@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, olivier.cloirec@free.fr, jwoithe@localhost, stefanr@s5r6.in-berlin.de

I have a modified version of Nosy which uses an mmap()ed buffer for
communication between the kernel and userspace.  It's much faster than
the original Nosy implementation.  This can be important if you're
attempting to monitor streaming devices like video and audio (or
firewire-net undergoing a load test).  I think it's beta-quality code,
but it Works For Me(TM).  If anyone is interested in trying it out,
let me know.  If enough people try it and it works for them, I'll make
a release of it.

			-- JF



