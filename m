Subject: Re: Out of memory on packet storm
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
In-Reply-To: <20040615133740.GA9321@phunnypharm.org>
References: <1087303700.8716.11.camel@HI260045.de.bosch.com>
	 <20040615133740.GA9321@phunnypharm.org>
Message-Id: <1087371846.5378.31.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 16 00:47:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Hi Ben,

Thats a good question, im not a expert in linux memory management. The
output of /proc/slabinfo (row 2 and 3) does not decrease.

The adapter does not response to any action anymore , i have to do a bus
reset to reanimate the card. I little bit confusing it,the kernel
traceback isnt printed any time the adapter "crashs/does not response",
but most of the time. 

After a bus reset the /proc/slabinfo count (size-512) is decreased to a
normal count... i dont know why? (ok, its good, but why)

Maybe it would be a workaround to insert a bus reset in
insert_dma_buffer() function of ohci1394, but i didnt tried it, yet.

Ciao Dan


Am Di, den 15.06.2004 schrieb Ben Collins um 15:37:
> On Tue, Jun 15, 2004 at 02:48:20PM +0200, Danilo Reinhardt wrote:
> > Hi,
> > 
> > just a question on the subsystem/ohci1394 driver.
> 
> If you stop the packet storm, do things settle back down, and
> allocations succeed again?
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
> 




