From: Shawn Sulma <fw@athos.cx>
Subject: Re: TSB43AB22/A IEEE-1394a-2000 on a Toshiba notebook
Message-ID: <20050106195348.GA567@value>
References: <20050106074440.GB3390@value> <41DD507A.5060109@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <41DD507A.5060109@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  6 11:54:42 2005
Content-type: text/plain; charset=us-ascii; munged=no
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thu, Jan 06, 2005 at 03:51:38PM +0100, Stefan Richter wrote:
| Shawn Sulma wrote:
| ...
| > http://nemaru.at.infoseek.co.jp/1394.html and
| > http://nemaru.at.infoseek.co.jp/file/1394_241827.diff.gz ).
| 
| If the problem was specific to the chip, it would be easy to wrap the
| workaround into a check of PCI device ID and vendor ID. Here is an
| example: http://marc.theaimsgroup.com/?m=107844007018916
| The PCI ID preprocessor macros come from linux/include/linux/pci_ids.h.
| There are also already checks for specific chips from Apple and NVidia
| in the driver that do the same thing.
| 
| However I think you need to check for the *motherboard*, not for the chip.
| 
| Aren't there some other Toshiba workarounds somewhere in the kernel? We
| should check if such workarounds are simple compile config options or
| whether they implement some probes. 

(again the disclaimer: when it comes to the kernel, I don't pretend to be
anything much more than a compiler-of-kernels, but...) I did some digging
today, and the thought occurred that this problem should only occur on later
Toshiba modules, so perhaps the same tricks to detect Toshiba ACPI can be
used to detect whether this needs to be done -- I'd be much happier if I
understood what the patch was doing, and how safe it is generally.

toshiba_acpi_init() in drivers/acpi/toshiba_acpi.c may be useful as a starting point.  

However, using something like this would cause a dependency of ohci on the
acpi modules (and even the toshiba acpi module), so it would probably need
to be protected by kernel config options. (sub option for OHCI "enable
Toshiba workaround" which depends on the Toshiba ACPI module?) There may be
other ways to do this; this is the first and most straightforward detection
that occurs to my unsophisticated eyes.

| If there is no specific machine
| check available, the Toshiba workaround for ohci1394 could be integrated
| as a compile option or more conveniently as a module load parameter. The
| last resort is to leave your patch external and put it e.g. into the
| Sourceforge Tracker of the Linux1394 project:
| http://sourceforge.net/tracker/?atid=352252&group_id=2252

Having it as a module load option would be acceptable to this user, at least
until it's better understood. :)

I will probably attach the patch to the tracker page in any case, with
references to this thread.

	Shawn Sulma



