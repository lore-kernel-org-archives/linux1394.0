From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] fix races in ieee1394_core.c
Message-ID: <20040504124427.GE3647@phunnypharm.org>
References: <16535.35963.980340.942613@cargo.ozlabs.ibm.com>
Mime-Version: 1.0
In-Reply-To: <16535.35963.980340.942613@cargo.ozlabs.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 05:52:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sf.net>
To: Paul Mackerras <paulus@samba.org>
Cc: linux1394-devel@lists.sf.net, torvalds@osdl.org, akpm@osdl.org

> Comments?  This patch does make firewire work better for me, although
> still not perfectly (it gets timeouts on the sbp2 login far too often,
> as well as aborted sbp2 commands from time to time).

I'll review this patch today. The logic seems correct, and for sure the
locking and packet handling around hpsb_packet_sent and
hpsb_packet_received is a bit stupid to say the least. It's a stretch
better than it used to be. I'd like to clean it up even more so than you
have with this patch. It's currently too easy to break, and too
confusing to trace a packet through the logic.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/

