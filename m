From: Ben Collins <bcollins@debian.org>
Subject: Re: Beaver In Detox AND IEEE1394 badness message
Message-ID: <20031126222052.GA462@phunnypharm.org>
References: <20031126221933.93553.qmail@web40909.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20031126221933.93553.qmail@web40909.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 26 14:32:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bradley Chapman <kakadu_croc@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

> blk: queue dfd658cc, I/O limit 4095Mb (mask 0xffffffff)
> 
> The badness message appears AFTER this line:
> 
> ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[10]  MMIO=[e8207000-e82077ff]  Max
> Packet=[2048]
> 
> It used to appear BEFORE this line. Do the IEEE1394 fixes in the detoxed beaver
> kernel have something to do with that? Or was it a fix in an earlier kernel?

Odd, I fixed one, and another one pops up. Sucks that it doesn't show up
for me, but thanks for the traceback.

Do things operate normally for you? Disabling kernel debug will kill the
message (the symptom, not the problem). With the fixes I sent Linus, I
am mainly interested in it just working.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



