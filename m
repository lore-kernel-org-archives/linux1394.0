Message-ID: <3FB65C5D.7040707@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: ohci hotplug problem
References: <3FB638C1.5090509@ict.tuwien.ac.at> <20031115141749.GT7904@phunnypharm.org>
In-Reply-To: <20031115141749.GT7904@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 09:04:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> Can you
> add some debugging around the nodemgr's up/down calls for the serialize
> lock to see if something is hanging?

It has for sure nothing to do with the nodemgr, because I load the 
module ieee1394 with "disable_nodemgr=1". Therefore I think, it is a 
problem of the ohci driver.

> I suspect that's the case, and I'd
> bet it wouldn't show up if you disabled the internal chip (IOW, it's one
> of those rarely seen bugs that affects multiple nodemgr threads).

Unfortunately my BIOS has no option to disable the internal chip, so I 
cannot test this.

Manfred




