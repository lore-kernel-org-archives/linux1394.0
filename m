Subject: Re: eth1394 link fragmentation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030328130027.GI12608@phunnypharm.org>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com> 
	<20030328130027.GI12608@phunnypharm.org>
Message-Id: <1048894503.1899.1231.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 15:36:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "KR,RAMAPRASAD   (HP-India,ex2)" <ramaprasad.kr@hp.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-03-28 at 05:00, Ben Collins wrote:
> On Fri, Mar 28, 2003 at 05:43:35PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
> > Hi Steve,
> > 
> > > > To test the fragmentation handling part, we forced the 
> > > max_payload to 500
> > > > and ran ping -s 1000 .... The receiving side is dumping at 
> > > ping -s 2500...
> > > > We'll debug this further to get that working.
> > 
> > That's fixed now. The ping was actually runing till 25 ICMP packets were
> > exchanged and then the dump was happening. The reason was
> > priv->pdgl_sz[sid]-- was not being done when a datagram was completely
> > received. This was causing the count to increase till 25. And then it was
> > trying to remove the oldest datagram when the list's actually empty...
> > 
> > Attached is a patch with the above fix and the tab setting corrected.
> > 
> > With respect to RFC compliance, I guess the next important thing to do would
> > be get the Config-Rom support in, i.e. IP/1394 driver should create the unit
> > directory as defined in the RFC.
> 
> I have looked over this patch a little. The basic setup looks good. I
> have a few nits though (and this is to Steve and KR both).
> 
> One main thing is that dgi->lock looks like it can be gotten rid of if
> dgi->pkt_cnt becomes an atomic counter. Use atomic_{dec,inc,read}
> instead.

I use the dgi->lock to make operations on both dgi->fail and
dgi->pkt_cnt be "atomic".  Looking further at the code, I think removing
dgi->lock would be OK, if both dgi->fail and dgi->pkt_cnt are made
atomic.

There is, however, another potential problem that I just noticed.  If
the call that sends a packet gets serialized with
ether1394_complete_cb(), then dgi->pkt_cnt will be 0 before all the
fragments are sent which will result in ether1394_dg_complete() being
called too soon.  Different logic needs to be used to determine that all
the fragments have been sent.  Maybe adding a done field to dgi that
gets set when all the packets are sent, and change the conditional the
check that all packets are sent to something like:

if( (atomic_read(&dgi->done) || atomic_read(&dgi->fail)) &&
    atomic_dec_and_test(&dgi->pkt_cnt) ) {
	ether1394_dg_complete(dgi);
}


Also, ether1394_dg_complete() gets called directly after a packet is
sent via GASP.  ether1394_complete_cb() should probably be called
instead.

> 
> There was some other things, (the tabbing was one, thanks for fixing
> that :). It's early in the morning, so give me a few to get them
> together.
> 
> All in all, great work!
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




