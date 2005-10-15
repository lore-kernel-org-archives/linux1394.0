Message-ID: <43515ADA.6050102@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394 unhandled interrupts bug in 2.6.14-rc2
References: <20051015185502.GA9940@plato.virtuousgeek.org>
In-Reply-To: <20051015185502.GA9940@plato.virtuousgeek.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 15 12:42:52 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net
Cc: jbarnes@virtuousgeek.org, linux-kernel@vger.kernel.org

jbarnes@virtuousgeek.org wrote:
> I've been experiencing a bug in the Fedora kernels for awhile involving
> the ohci1394 driver.  If I include the driver in my initrd (causing it
> to be loaded at boot time), the IRQ corresponding to my TI OHCI firewire
> controller is disabled
...
> this is a Toshiba Satellite laptop)

Somebody mentioned this Linux-on-Toshiba-Satellite page recently on 
linux1394-user: http://www.janerob.com/rob/ts5100/index.shtml
The patch available from there was briefly discussed in February:
http://marc.theaimsgroup.com/?l=linux1394-devel&t=110786507900006

Does this patch correct the problem on your machine?
-- 
Stefan Richter
-=====-=-=-= =-=- -====
http://arcgraph.de/sr/

