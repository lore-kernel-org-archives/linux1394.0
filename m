Message-ID: <466C7B9A.1070005@s5r6.in-berlin.de>
Date: Mon, 11 Jun 2007 00:30:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fix to ether1394_tx in ether1394.c
References: <000d01c7a6bf$ea15f3a0$be41dae0$@E.Ugarte.1@gsfc.nasa.gov>
In-Reply-To: <000d01c7a6bf$ea15f3a0$be41dae0$@E.Ugarte.1@gsfc.nasa.gov>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Carlos E. Ugarte" <Carlos.E.Ugarte.1@gsfc.nasa.gov>
Cc: linux1394-devel@lists.sourceforge.net

Carlos E. Ugarte wrote on 2007-06-04:
> This patch fixes a problem that occurs when packets cannot be sent across
> the ieee1394 bus and we return NETDEV_TX_BUSY in the net driver "hard start
> xmit" routine ether1394_tx. When we return NETDEV_TX_BUSY the stack will
> call ether1394_tx again with the same skb. So we need to restore the header
> to look like it did before we munged it for xmit over ieee1394.
[...]

Just a quick note on the patch handling:  I compile-tested the patch on
2.6.22-rc (after refresh for that kernel) and did a run-time test
between an OS X box and a Linux box.  Alas I wasn't able to provoke the
circumstances under which the patch becomes effective, and the test
setup has other stability issues which are unaffected by the patch.
I'll modify the setup (Linux--Linux probably) and will try to actually
understand eth1394's header manipulations with and without the patch... :-)
-- 
Stefan Richter
-=====-=-=== -==- -=-==
http://arcgraph.de/sr/



