Subject: Re: [PATCH] Async Stream Support (libraw1394)
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030803045840.GA19268@indigita.com>
References: <20030803045840.GA19268@indigita.com>
Message-Id: <1059937904.2451.128.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  3 12:18:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: Ben Collins <bcollins@debian.org>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2003-08-02 at 21:58, Jim Radford wrote:
> Hi All,
> 
> Here a patch for the libraw1394 that adds support for sending async
> stream packets.
> 
> Anyone have an opinion on if the async stream interface should include
> a speed?  Currently the async functions don't, and the isoch ones do.

My personal opinion on this is to include a parameter for the speed, but
make the parameter accept "-1" or an enumeration to indicate fastest
speed that all nodes can handle.  That way if an application wants to
ensure that all nodes can receive the packet, it won't have to always
default to S100 or figure out for itself the fastest speed for all
devices.

Another item to consider regarding async streams is handling the
broadcast channel.  At the moment, eth1394 allocates a context for
receiving packets on the broadcast channel.  Unfortunately, this
prevents any other code from getting packets from the broadcast
channel.  Handling of the broadcast channel really needs to be moved to
the core 1394 code so that different high level drivers can receive
packets sent on it.





