Subject: Re: PCILynx implementors - please!
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F475E5D.1080802@ict.tuwien.ac.at>
References: <20030716134546.A28206@morpheus>
	 <3F475E5D.1080802@ict.tuwien.ac.at>
Message-Id: <1061830059.6662.452.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 21:02:49 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2003-08-23 at 05:30, Manfred Weihs wrote:
> > By "packet-based" mode I mean an interrupt is triggered once every N
> > packets received. Whereas in "buffer-based" mode an interrupt is
> > triggered once every N bytes of data are received. (where N is chosen
> > by the user)
> > 
> > I suppose at worst the PCILynx could only work in packet-based mode,
> > but hopefully it has some way to support buffer-based reception.
> 
> If I interpreted the specification correctly, it seems that this is not 
> possible.

The "buffer-fill" mode can be emulated in the low level driver software
so that upper layers that are expecting multiple packets in a buffer
will still work as expected.  I've written a driver for TI's GP2Lynx
which has no DMA capabilities that implements support for the raw iso
interface.  This driver notifies upper layers that N packets have been
received with irq_interval is > 1.  I can email the files to anyone who
is interested.  I just haven't released it yet as parts are still
untested and I haven't had time to forward port it to the trunk line.

> 
> Manfred
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: VM Ware
> With VMware you can run multiple operating systems on a single machine.
> WITHOUT REBOOTING! Mix Linux / Windows / Novell virtual machines
> at the same time. Free trial click here:http://www.vmware.com/wl/offer/358/0
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




