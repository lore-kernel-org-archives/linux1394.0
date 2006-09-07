Message-ID: <4500743D.9000403@s5r6.in-berlin.de>
Date: Thu, 07 Sep 2006 21:34:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Fwd: Re: ohci1394: steps to implement suspend/resume]
References: <44FEDF5D.9060707@s5r6.in-berlin.de>
	<1157590416.22705.269.camel@localhost.localdomain>
In-Reply-To: <1157590416.22705.269.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: linuxppc-dev@ozlabs.org, linux1394-devel@lists.sourceforge.net, Pavel Machek <pavel@ucw.cz>

Benjamin Herrenschmidt wrote:
> On Wed, 2006-09-06 at 16:46 +0200, Stefan Richter wrote:
[...]
>> We already broke your platform code once by what was meant as a bugfix
>> for non-PMacs. It'd be good to know enough to not repeat such mistakes...
> 
> The PowerMac code will stop the chip clocks. It should be used as the
> last step of the suspend sequence and first step of the return sequence,
> in _addition_ to your new code.

Thanks for the help.

> Note also that the code you posted lacks calls to pci_set_power_state()...

Pavel submitted a respective patch on 2006-09-05; I will integrate them
both.
-- 
Stefan Richter
-=====-=-==- =--= --===
http://arcgraph.de/sr/



