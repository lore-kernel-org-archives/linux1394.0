From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 link fragmentation
Message-ID: <20030328130027.GI12608@phunnypharm.org>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 05:03:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, Mar 28, 2003 at 05:43:35PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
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
> 
> Attached is a patch with the above fix and the tab setting corrected.
> 
> With respect to RFC compliance, I guess the next important thing to do would
> be get the Config-Rom support in, i.e. IP/1394 driver should create the unit
> directory as defined in the RFC.

I have looked over this patch a little. The basic setup looks good. I
have a few nits though (and this is to Steve and KR both).

One main thing is that dgi->lock looks like it can be gotten rid of if
dgi->pkt_cnt becomes an atomic counter. Use atomic_{dec,inc,read}
instead.

There was some other things, (the tabbing was one, thanks for fixing
that :). It's early in the morning, so give me a few to get them
together.

All in all, great work!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



