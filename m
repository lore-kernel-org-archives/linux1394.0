MIME-Version: 1.0
Message-ID: <16668.58829.522123.500592@gargle.gargle.HOWL>
From: "John Stoffel" <stoffel@lucent.com>
Subject: 2.6.8-rc4, SMP and sbp2 - bad combination?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 13 09:02:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I've moved this over from the linux1394-users list, since it seems to
make more sense here.  I've been trying to use a USB2.0/ieee1394
external case with a WD 120gb drive.  Doesn't work under either setup,
though it lasts longer under USB 2.0 use.  But when it fails, it takes
out the system.  At least under ieee1394 use, it just locks up the
drive.

In any case, I've been talking with some people and exchanging emails
and I'm going to try using a NON-SMP kernel on my system, to see if
that's causing some of the problems.  

Does anyone who has sbp2 working properly under linux 2.6.6 or newer
use SMP systems?  Can you post what your setup and kernel config is so
that hopefully other people can re-produce your setup and get things
working?  Or at least help narrow down where the problem is?

Thanks,
John



