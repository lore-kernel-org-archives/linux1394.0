From: Ben Collins <bcollins@debian.org>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
Message-ID: <20040331050504.GH13168@phunnypharm.org>
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br> <20040325031633.GN2255@phunnypharm.org> <or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br> <200403310005.33631.dtor_core@ameritech.net>
Mime-Version: 1.0
In-Reply-To: <200403310005.33631.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 21:12:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net, Alexandre Oliva <oliva@lsd.ic.unicamp.br>

> Mar 30 11:59:10 core kernel:  [<c0242eee>] hpsbpkt_thread+0xbe/0xf0
> Mar 30 11:59:10 core kernel:  [<c0242eee>] hpsbpkt_thread+0xbe/0xf0
> Mar 30 11:59:10 core kernel:  [<c0242e30>] hpsbpkt_thread+0x0/0xf0
> Mar 30 11:59:10 core kernel:  [<c01052e5>] kernel_thread_helper+0x5/0x10

I cannot see how this can happen. hpsbpkt_thread takes the packet _off_
the list, and then calls the packet callback. Even if the packet's
callback were to free it, it's still off the list. The only way this can
happen is if hpsbpkt_thread takes it off the list, and while it's doing
the callback, something puts it _back_ on a list.

This is likely a bug in sbp2.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



