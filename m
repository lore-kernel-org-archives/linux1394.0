From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: 2.4.21/962 build problem
MIME-Version: 1.0
Message-Id: <200306181620.37985.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 16:21:08 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm having some trouble building 2.4.21 using the nightly tarball 
(revision 962).

First of all the tarball seems to be missing Config.in.  So I used the 
one from 2.4.21.  That lets "make oldconfig" work.

Second, it fails in "make dep" with this message:

make -C ieee1394 fastdep
make[4]: Entering directory `/usr/src/linux-2.4.21/drivers/ieee1394'
make[4]: *** No rule to make target `fastdep'.  Stop.
make[4]: Leaving directory `/usr/src/linux-2.4.21/drivers/ieee1394'

The kernel is building for Athlon-SMP with symbol versioning disabled.

What do I need to do to get this to build?

-Dan



