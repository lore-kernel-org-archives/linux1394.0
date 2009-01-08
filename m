From: Jarod Wilson <jarod@redhat.com>
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
Date: Thu, 8 Jan 2009 11:16:38 -0500
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
In-Reply-To: <4965D58E.1050606@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200901081116.39388.jarod@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>
Cc: dcm@acm.org

On Thursday 08 January 2009 05:29:34 Stefan Richter wrote:
> David Moore wrote:
> > BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
> ...
> > Pid: 24868, comm: lt-grab_gray_im Tainted: G        W 2.6.27.7-134.dcm.fc10.x86_64 #1
> ...
> > Call Trace:
> >  [<ffffffffa00499cc>] ? shutdown_resource+0x14/0x2d [firewire_core]
> >  [<ffffffff81166e2b>] idr_for_each+0x6f/0xb0
> >  [<ffffffffa00499b8>] ? shutdown_resource+0x0/0x2d [firewire_core]
> >  [<ffffffff810b8e09>] ? virt_to_head_page+0x31/0x41
> >  [<ffffffff81031023>] ? need_resched+0x1e/0x28
> >  [<ffffffffa004995e>] fw_device_op_release+0xb5/0x10f [firewire_core]
> ...
> 
> IIRC some recent kernels had buggy IDR code.  The DRM subsystem and
> networking subsystem suffered from it for example.  Jarod, do you know
> if 2.6.27.7-134 has IDR issues?

Hm... Well, there was the idr patch that went into 2.6.27.8 that broke
drm, but was evidently designed to fix *something* that was wrong with
idr in 2.6.27.7 and earlier... Then a fix for the fix added, circa
2.6.27.8-148...

So 2.6.27.7-134 shouldn't have had the buggy idr that broke drm, but
did have the earlier buggy idr that patch was intended to fix. Might be
worth David trying with 2.6.27.9-159 (latest F10 update kernel) or an
even later kernel, where all the idr fun should definitely be settled.

-- 
Jarod Wilson
jarod@redhat.com



