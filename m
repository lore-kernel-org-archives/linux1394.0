From: randy_dunlap <rdunlap@xenotime.net>
Subject: Re: [PATCH] enable ohci1394_pci_suspend/resume on all PPC macs
 (patch taken from 2.6.13-rc2)
Message-Id: <20050709110011.17016643.rdunlap@xenotime.net>
In-Reply-To: <20050709175323.GD29099@phunnypharm.org>
References: <200507091144.j69Bisrv032299@einhorn.in-berlin.de>
	<20050709175323.GD29099@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:01:02 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 9 Jul 2005 13:53:23 -0400 Ben Collins wrote:

| Applied.

I'm just looking for some clarification.

Does this mean "applied to the linux1394 SVN repository,"
or will it be sent to Linus soon?

| On Sat, Jul 09, 2005 at 01:44:54PM +0200, Stefan Richter wrote:
| > Warning: I am not able to prove correctness of the patch.
| > 
| > - - - - - - - - - - - - 8< - - - - - - - - - - - -
| > 
| > Replace CONFIG_PMAC_PBOOK by CONFIG_PPC_PMAC/ in ohci1394's suspend
| > and resume callbacks. Patch taken from linux-2.6.13-rc2. Original
| > author of the patch is not known to me.

Thanks,
---
~Randy



