Message-ID: <466A8A6E.2060007@s5r6.in-berlin.de>
Date: Sat, 09 Jun 2007 13:09:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Which controllers has Juju been tested with yet? (was Re: [PATCH]
	Fix pci resume to not pass in a __be32 config rom.)
References: <11810860252987-git-send-email-krh@redhat.com>
In-Reply-To: <11810860252987-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote on 2007-06-06:
> This patch changes the way we reuse the config rom so that we avoid
> this problem.

I was just trying it on a notebook with NEC based CardBus--FireWire
adapter (an OrangeLink card).  Somehow it refuses to work with Juju
today, with and without this new patch.  There are lots of I/O errors
when sd_mod tries to take over a newly attached SBP-2 disk.  The old
stack is OK with the same hardware/kernel/room_temperature/phase_of_moon
combination.  Now I'm off to get hold of a VIA based CardBus card or so...

So far, Juju worked for me with
  - VIA VT6306 (on two different motherboards),
  - TI TSB82AA2,
  - Agere FW323.
That NEC controller sort of worked with Juju at some point too, but I
don't exactly remember the extent and circumstances.

BTW, ejecting the CardBus card while fw-ohci is loaded results in
immediate lockup.  (Seen with Juju backported onto 2.6.20.y.  I didn't
get a panic message.)
-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/



