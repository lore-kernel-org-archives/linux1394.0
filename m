From: Ben Collins <bcollins@debian.org>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
Message-ID: <20040325031633.GN2255@phunnypharm.org>
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
Mime-Version: 1.0
In-Reply-To: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 19:48:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Cc: linux1394-devel@lists.sourceforge.net

> Warning: kfree_skb passed an skb still on a list (from 00000000).
> ------------[ cut here ]------------
> kernel BUG at net/core/skbuff.c:225!
> invalid operand: 0000 [#1]
> CPU:    0
> EIP:    0060:[<0226dead>]    Not tainted
> EFLAGS: 00010206   (2.6.3-2.1.253.2.1)
> EIP is at __kfree_skb+0x19/0xe6
> eax: 00000045   ebx: 1edf74ec   ecx: 02389fa0   edx: 0230d3f8
> esi: 22903c20   edi: 00000246   ebp: 00000000   esp: 2150cfd0
> ds: 007b   es: 007b   ss: 0068
> Process khpsbpkt (pid: 14, threadinfo=2150c000 task=21603340)
> Stack: 022f8553 00000000 1edf74ec 1edf74ec 228bfae4 228bfaab 00000000 00000000
>        0210b1d9 00000000 00000000 00000000
> Call Trace:
>  [<228bfae4>] hpsbpkt_thread+0x39/0x1b1 [ieee1394]
>  [<228bfaab>] hpsbpkt_thread+0x0/0x1b1 [ieee1394]
>  [<0210b1d9>] kernel_thread_helper+0x5/0xb

If this call trace is right, something is really weird. hpsbpkt_thread
atomically removes the skb's from the list and calls the complete
function. Only thing I can think of is that somehow it is getting put
back on a list by the complete callback, and also being free'd.

Do any of the callbacks reuse a packet or some other evil thing?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



