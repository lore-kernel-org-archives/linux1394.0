From: Ben Collins <bcollins@debian.org>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently on 2.6.8.1
Message-ID: <20040909022354.GA9674@phunnypharm.org>
References: <Pine.LNX.4.44.0409050434540.8779-100000@sasami.anime.net> <73daea8c7894ee1ac48c205bee8e7f43@localhost>
Mime-Version: 1.0
In-Reply-To: <73daea8c7894ee1ac48c205bee8e7f43@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  8 19:26:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> What we see is not necessarily sbp2's fault, it may also be a bug
> in one of the scsi drivers, or in the interaction between sbp2 and
> scsi.

That's probably a good guess. When the scsi layer was changing a lot, I
was constantly fighting API changes that were causing lockups in the
probing callbacks. I wouldn't doubt if there were more things (maybe when
SMP or preempt is compiled in) that are causing similar problems in the
xmit/recv stuff.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



