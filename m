Subject: Re: 2.4.22: sbp2 module gets stuck
From: Ulrich =?ISO-8859-1?Q?M=FCller?= <ulrich.mueller42@web.de>
Message-Id: <1065261811.5444.6.camel@tux>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct  4 03:05:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I've encountered the same problem with 2.4.22. I found that the
semaphore problem is related to the following lines. Removing one of the
locks works fine for me, however I'm not sure if this is a proper fix or
just a workaround for the real problem.

BR,
Ulrich

diff -urp linux-2.4.22-1.2061.nptl/drivers/ieee1394/sbp2.c
linux-2.4.22-1.2061.nptl-sbp2/drivers/ieee1394/sbp2.c
--- linux-2.4.22-1.2061.nptl/drivers/ieee1394/sbp2.c    2003-08-25
13:44:42.000000000 +0200
+++ linux-2.4.22-1.2061.nptl-sbp2/drivers/ieee1394/sbp2.c      
2003-10-04 11:55:04.000000000 +0200
@@ -1778,7 +1778,6 @@ static int sbp2_agent_reset(struct scsi_

        if (wait) {
                down(&packet->state_change);
-               down(&packet->state_change);
        }

        /*





