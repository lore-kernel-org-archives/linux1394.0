Message-ID: <4965D58E.1050606@s5r6.in-berlin.de>
Date: Thu, 08 Jan 2009 11:29:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
In-Reply-To: <1231404355.18613.68.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org, Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
...
> Pid: 24868, comm: lt-grab_gray_im Tainted: G        W 2.6.27.7-134.dcm.fc10.x86_64 #1
...
> Call Trace:
>  [<ffffffffa00499cc>] ? shutdown_resource+0x14/0x2d [firewire_core]
>  [<ffffffff81166e2b>] idr_for_each+0x6f/0xb0
>  [<ffffffffa00499b8>] ? shutdown_resource+0x0/0x2d [firewire_core]
>  [<ffffffff810b8e09>] ? virt_to_head_page+0x31/0x41
>  [<ffffffff81031023>] ? need_resched+0x1e/0x28
>  [<ffffffffa004995e>] fw_device_op_release+0xb5/0x10f [firewire_core]
...

IIRC some recent kernels had buggy IDR code.  The DRM subsystem and
networking subsystem suffered from it for example.  Jarod, do you know
if 2.6.27.7-134 has IDR issues?

That said, I still need to test the new ioctls here, and the change from
a client resource list to a client resource IDR deserves longer
stress-testing as well.  (So far I did my tests on 2.6.28-rc9 SMP i586
and 2.6.28 SMP x86-64.)

Unless I'm missing something in this call trace, the NULL dereference
was either r->release or r->release(), or...?  The latter shouldn't
happen since I always set r->release before putting something into the
idr, and the latter shouldn't happen if lib/idr.c works correctly...

(Well, one's own mistakes are the ones that are the hardest to spot.)
-- 
Stefan Richter
-=====-==--= ---= -=---
http://arcgraph.de/sr/



