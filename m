Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
	<20040325031633.GN2255@phunnypharm.org>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <20040325031633.GN2255@phunnypharm.org>
Message-ID: <or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 20:25:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 25, 2004, Ben Collins <bcollins@debian.org> wrote:

> If this call trace is right, something is really weird. hpsbpkt_thread
> atomically removes the skb's from the list and calls the complete
> function. Only thing I can think of is that somehow it is getting put
> back on a list by the complete callback, and also being free'd.

> Do any of the callbacks reuse a packet or some other evil thing?

A thought that just occurred to me (I haven't looked at the code): if
the firewire-connected disk enters power-save mode, it takes some time
to bring it back to speed.  Could it possibly be the case that the
hpsb layer times out the request, and then gets a response later?

I thought of this because the two times I got the problem I described,
it was after leaving the notebook on overnight, and I found the disks
dead when I got up.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



