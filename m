Subject: Re: some notes on eth1394 testing
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030630210214.GA501@phunnypharm.org>
References: <00ff01c33f43$90e3c1f0$ebc2aa84@fusion>
	<1057007704.6044.7997.camel@stevek> <013401c33f4f$82d77370$ebc2aa84@fusion>
	 <20030630210214.GA501@phunnypharm.org>
Message-Id: <1057012998.6045.8005.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 15:44:19 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Judd Tracy <jtracy@ist.ucf.edu>, Bradley Klinkradt <b_klinkradt@yahoo.com>, "KR,RAMAPRASAD      (HP-India,ex2)" <ramaprasad.kr@hp.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-30 at 14:02, Ben Collins wrote:
> > I guess it can be interpereted that the default mtu should be 1500, but the
> > note also states that it should work with the larger MTU size.  To
> > arbitrarily limit it to 1500 will just kill the performance and latency.
> > 
> > Having our MTU size high should not effect Windows in anyway either.  The
> > only thing the MTU is used for is determining when to fragment IP packets on
> > transmit.
> 
> If I understand correctly, we should be able to send packets of atleast
> max_rec to the remote, and not expect anything > than our max_rec in
> return.
> 
> If our MTU is > than the remote's max_rec, we could expect to do link
> level fragmentation just for that node. Likewise, we would expect the
> same from the remote if our max_rec is < than it's MTU. This wouldn't
> affect all nodes.
> 
> So if Windows doesn't work with packets as large as its reported
> max_rec, then IMO, it is broken, and not us.

Anyone know how to send a bug report to Microsoft?

> 
> However, I think the problem we are seeing is that increasing our
> max_rec means we end up sending packets > than the remotes max_rec.

I don't think that's the problem.  eth1394 computes the maxpayload for a
given destination as the minimum of the local max_rec (that's the
largest it can send), the remote max_rec as reported in the ARP1394
packet, and the max packet size allowed for the speed between to the 2
nodes.  It actually takes off a couple quadlets for overhead as well. 
The code is in ether1394_parse_encap().

> 
> Also, I wonder what to do in the event of a conflict with the arp's
> max_rec and the speed maps max_rec...likely we should take the minimum
> of both, and use that as a max for the speed aswell.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




