Message-ID: <4357E2D3.9090206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new PCI quirk for Toshiba Satellite?
References: <20051015185502.GA9940@plato.virtuousgeek.org> <43515ADA.6050102@s5r6.in-berlin.de> <20051015202944.GA10463@plato.virtuousgeek.org> <20051015204040.GA10537@plato.virtuousgeek.org> <20051020000614.GI18295@kroah.com>
In-Reply-To: <20051020000614.GI18295@kroah.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 20 11:36:49 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-pci@atrey.karlin.mff.cuni.cz
Cc: Greg KH <greg@kroah.com>, Jesse Barnes <jbarnes@plato.virtuousgeek.org>, Jesse Barnes <jbarnes@virtuousgeek.org>, gregkh@suse.de

Greg KH wrote:
> On Sat, Oct 15, 2005 at 01:40:40PM -0700, Jesse Barnes wrote:
>>>On Sat, Oct 15, 2005 at 09:39:06PM +0200, Stefan Richter wrote:
>>>>Somebody mentioned this Linux-on-Toshiba-Satellite page recently on 
>>>>linux1394-user: http://www.janerob.com/rob/ts5100/index.shtml
>>>>The patch available from there was briefly discussed in February:
>>>>http://marc.theaimsgroup.com/?l=linux1394-devel&t=110786507900006
...
>>It seems that the PCI config space isn't programmed correctly on these
>>machines for some reason, so the fix below allows my OHCI device to work
>>if I pass 'toshiba=1'.  This seems like something that belongs in the
>>PCI layer instead though, doesn't it?
> 
> Yes, looks like it should be a pci quirk instead.

I gather from DMI info provided by Rob and Jesse that affected machines 
could be determined by dmi_check_system() using these two checks:
   - DMI_SYS_VENDOR contains "TOSHIBA" && DMI_PRODUCT_VERSION contains
     "PS5", i.e. most of Satellite 5xxx, as well as
   - DMI_SYS_VENDOR contains "TOSHIBA" && DMI_PRODUCT_VERSION contains
     "PSM4", i.e. all Satellite M4x.
A few more series are probably affected too.

http://marc.theaimsgroup.com/?l=linux-kernel&m=112955338318326
http://marc.theaimsgroup.com/?l=linux-kernel&m=112974457930368
http://linux.toshiba-dme.co.jp/linux/eng/speclist.php3

BTW, the author of the initial incarnation of the patch is this person:
http://nemaru.at.infoseek.co.jp/1394.html
-- 
Stefan Richter
-=====-=-=-= =-=- =-=--
http://arcgraph.de/sr/



