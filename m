Subject: libraw1394 branches
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1035408874.13377.14.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 14:41:07 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I merged the weihs branch of libraw1394 into trunk and created a new
branch of libraw1394 for rawiso. Let me know if you run into problems. 

BTW, I noted that Manfred Weihs modified Makefile.am to distribute
kernel-raw1394.h upon installation. This is probably a good idea for
apps that want to bypass libraw for some reason, and we don't have a
better distribution mechanism at the moment. This is similar to the
arrangement where libdv distributes the dv1394.h header. Any issues?

+-DRD-+






