Message-Id: <200404042020.i34KKcN8002127@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Call for patches
In-Reply-To: <20040401153735.GV13168@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  4 13:21:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On  1 Apr, Ben Collins wrote:
> Can I get people to resend patches to me that have not been merged in
> the repo? I've got some time to get things merged and sync with Linus
> again.

There was an incident reported to linux1394-user lately where a
buggy OHCI card put stream packets or something into the selfid
buffer and generated many bogus selfid interrupt events. The
corrupt selfid buffer contents ultimately lead to kernel panic in
the ieee1394 driver when it operated on the false selfid packets.

There has to be a check for "0b10" in the highest two bits of the
selfid packets to avoid crashes because of those buggy cards. I
don't know though if we can do anything against the bogus
interrupts which of course generate certain system load and
disturb data reception.

The incident is archived here:
http://marc.theaimsgroup.com/?l=linux1394-user&m=107836405317462&w=2
http://marc.theaimsgroup.com/?l=linux1394-user&m=107970448004489&w=2

I will perhaps re-post a version of a patch archived there that
prevents the kernel panic at least.
-- 
Stefan Richter
-=====-=-=-- -=-- --=--
http://arcgraph.de/sr/




