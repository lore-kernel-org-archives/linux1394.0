Subject: Fix for preempt compiling not in yet (2.4)?
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
Message-Id: <1056050956.4999.4.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 12:30:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Hi,

I thought I saw something in list a couple of weeks ago about some
#ifdefs in the IEEE1394 source specific for compiling with preemption.
It's not in the current 2.4 CVS version. Is this only included in
the 2.5 version?

I am missing an #include <linux/sched.h> in csr.c

Maybe the same #ifdef construction as in 2.5 can be used for 2.4?

Cheers,

Jurgen 




