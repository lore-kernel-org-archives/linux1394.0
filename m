Date: Mon, 2 Jul 2007 15:54:47 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: ping: [GIT PULL] ieee1394 fixes
Message-ID: <tkrat.c55f5a5f5f6f4b57@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On 29 Jun, Stefan Richter wrote:
> Linus, please pull from the for-linus branch at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus
> 
> to receive the following updates.
> 
> Stefan Richter (2):
>       firewire: fix async reception on big endian machines
>       firewire: add Kconfig help on building both stacks
> 
> 
>  drivers/firewire/Kconfig   |   65 +++++++++++++++++++++++------------
>  drivers/firewire/fw-ohci.c |    6 ++--
>  2 files changed, 46 insertions(+), 25 deletions(-)

Linus, this fixes a show-stopping bug on big endian CPUs.  Thanks,
-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/




