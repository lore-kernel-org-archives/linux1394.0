Subject: RE: eth1394 link fragmentation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
Message-Id: <1048873003.1903.1074.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 09:37:33 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD   (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-03-28 at 04:13, KR,RAMAPRASAD (HP-India,ex2) wrote:
> Hi Steve,
> 
> > > To test the fragmentation handling part, we forced the 
> > max_payload to 500
> > > and ran ping -s 1000 .... The receiving side is dumping at 
> > ping -s 2500...
> > > We'll debug this further to get that working.
> 
> That's fixed now. The ping was actually runing till 25 ICMP packets were
> exchanged and then the dump was happening. The reason was
> priv->pdgl_sz[sid]-- was not being done when a datagram was completely
> received. This was causing the count to increase till 25. And then it was
> trying to remove the oldest datagram when the list's actually empty...

Glad to hear that you fixed another problem.  There are several boundary
cases of the link fragmentation code that needs to be tested though that
may be difficult to do.  I've listed some of the cases below.

1. Verify that when the list of partial datagrams received reaches its
maximum size, that the oldest one is properly discarded without memory
leaks.  You'll probably have to have a hacked up version on the sending
side to only send the first couple packets of a single datagram to let
the receive partial datagram list fill up.

2. Verify that the receive can reconstruct a datagram if the packets are
sent out of order.  I don't think this would happen in reality, but I
did code the datagram reconstruction code to handle this case, so it
would be nice to see if it works as intended.

3. Verify that when an old partial datagram is being held in the partial
datagram list, that when its datagram label gets reused, that the old
partial datagram is discarded without leaking memory.

All three of these cases may be difficult to verify, but its important
to show that this code works otherwise, someone will get bitten by a bug
later.

> 
> Attached is a patch with the above fix and the tab setting corrected.
> 
> With respect to RFC compliance, I guess the next important thing to do would
> be get the Config-Rom support in, i.e. IP/1394 driver should create the unit
> directory as defined in the RFC.

There's also broadcast and multicast support that needs to be added.  I
need to look at the RFC again, but I think those just get sent via GASP
formatted packets on the broadcast channel.

> 
> Cheers,
> Rampi
> 

Thanks again for helping out on this.  It's really appreciated.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




