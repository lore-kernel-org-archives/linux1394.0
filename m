From: Ben Collins <bcollins@debian.org>
Subject: Re: unresolved symbols in rev 616 + 2.4.19
Message-ID: <20021019234224.GE498@phunnypharm.org>
References: <200210191727.g9JHRRAO022220@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210191727.g9JHRRAO022220@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 16:43:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Oct 19, 2002 at 07:30:21PM +0200, Stefan Richter wrote:
> ieee1394_transactions.c: In function `hpsb_free_tlabel':
> ieee1394_transactions.c:225: warning: implicit declaration of function `__clear_bit'
> 
> nodemgr.c: In function `raw1394_read_proc':
> nodemgr.c:108: warning: implicit declaration of function `sem_getcount'
> 
> depmod: *** Unresolved symbols in /lib/modules/2.4.19test/kernel/drivers/ieee1394-616/ieee1394.o
> depmod:         __clear_bit
> depmod:         sem_getcount

Fixed, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



