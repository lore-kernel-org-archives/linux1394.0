In-Reply-To: <0657FDEE-17DC-11D9-A0C5-003065DBFE3C@monsterbot.com>
References: <0657FDEE-17DC-11D9-A0C5-003065DBFE3C@monsterbot.com>
Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <3A3A4D54-182D-11D9-A0C5-003065DBFE3C@monsterbot.com>
From: john Galloway <jrg@monsterbot.com>
Subject: Re: [OpenH323]anyone have ohphone Linux directly using a 1394 camera?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  6 23:53:57 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: openh323@openh323.org
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Just to pass on a clarification from Dan,

On Oct 6, 2004, at 2:09 PM, john Galloway wrote:
>
> dc1394_vloopback only works in pipe mode (i.e. I assume
> mmap mode is just not coded)
not true, mmap mode is supported, and the flurry of "unhanded
ioctls" also are not necessarily bad, since v4l has lots
not appropriate to IIDC.  So more investigation is needed
to see why mmap mode was not producing an image for me with
xawtv or ohphone via the v4l loopback module fed from dc1394_vloopback.
  -jrg

p.s.
   Its likely been said by many, but just let me repeat
how much I appreciate the participation on these lists.
As a lone developer I don't have anyone in the next office
(cube most likely) to go mull over problems with.  Without
this resource I'd be stuck.  So thanks.




