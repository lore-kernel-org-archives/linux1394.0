Message-ID: <41DD507A.5060109@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: TSB43AB22/A IEEE-1394a-2000 on a Toshiba notebook
References: <20050106074440.GB3390@value>
In-Reply-To: <20050106074440.GB3390@value>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  6 06:53:19 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Shawn Sulma wrote:
...
> http://nemaru.at.infoseek.co.jp/1394.html and
> http://nemaru.at.infoseek.co.jp/file/1394_241827.diff.gz ).
> 
> I'm not a kernel hacker by any stretch of the imagination, nor a pci or
> firewire one, but it looks simple enough.  I do know that with this, the
> ohci module loads properly and everything seems to work fine after that. 
> What I *don't* know is if this somehow trashes all other firewire
> implementations.  Perhaps it should be wrapped with a check of some sort to
> see if it's needed.

I don't know what the patch is doing either. The Japanese site could
perhaps provide cluse for those who are familiar to PCI.

If the problem was specific to the chip, it would be easy to wrap the
workaround into a check of PCI device ID and vendor ID. Here is an
example: http://marc.theaimsgroup.com/?m=107844007018916
The PCI ID preprocessor macros come from linux/include/linux/pci_ids.h.
There are also already checks for specific chips from Apple and NVidia
in the driver that do the same thing.

However I think you need to check for the *motherboard*, not for the chip.

Aren't there some other Toshiba workarounds somewhere in the kernel? We
should check if such workarounds are simple compile config options or
whether they implement some probes. If there is no specific machine
check available, the Toshiba workaround for ohci1394 could be integrated
as a compile option or more conveniently as a module load parameter. The
last resort is to leave your patch external and put it e.g. into the
Sourceforge Tracker of the Linux1394 project:
http://sourceforge.net/tracker/?atid=352252&group_id=2252
-- 
Stefan Richter
-=====-=-=-= ---= --==-
http://arcgraph.de/sr/



