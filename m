Message-ID: <4C57D726.9040901@s5r6.in-berlin.de>
Date: Tue, 03 Aug 2010 10:45:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev
	ABI v4 kernel header
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTi=gxat0gxVRd7_Psm8L7Dk99N_459C20jTV-0uh@mail.gmail.com>
In-Reply-To: <AANLkTi=gxat0gxVRd7_Psm8L7Dk99N_459C20jTV-0uh@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> More review.
> 
> On Fri, Jul 23, 2010 at 6:11 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>>      Treat the kernel's iso context handle as opaque item.
> 
> +	handle->iso.kernel_handle = create.handle;
> does this depend on a kernel revision to supply a valid handle?

All kernels fill in the .handle before the ioctl returns:
http://lxr.linux.no/#linux+v2.6.22/drivers/firewire/fw-cdev.c#L640

>>      Fix FCP and ARM source node ID on new firewire backend.
>>      Filter incoming requests per card.
> 
> Ugly situation before the patches, but I have not yet tested this, and
> I do not know when I will be able to (don't make custom kernels much
> these days).

While I was not able yet to confirm this with the original motivator
(FFADO with >1 audio devices),  I did at least confirm that this fixes
FFADO with 1 audio device + other devices on the same bus.  And I tested
it with gscanbus, dvgrab, and kino of course to make sure that these
don't regress.

> Same goes for 2 more recent commits:
> Update struct fw_cdev_allocate_usage for cdev v4 kernel header.

[Here, only regression tests are possible since the extension to
fw_cdev_allocate is not of any use to libraw1394.  Besides runtime
regression tests I did of course also test that compilation is possible
with old and new kernel headers alike.]

> Implement raw1394_(start)phy_packet_write() on new firewire backend

[I tested it with firecontrol and various different PHY packet types.
For confirmation I monitored effects of gap-count altering PHY config
packets and effects of ping packets, and I ran a firewire-cdev based PHY
packet listener on another node.]

> to which I ask "new?" ;-)

Well, the initial commit of this backend is from 03/2007, isn't it like
it was yesterday?  :-)

Sometimes I call the drivers the "newer stack", since something newer
does not have to be new...  Maybe the changelogs should call
libraw1394's firewire-cdev backend the "fw backend", like it is called
in the source code.  Or "firewire-cdev backend".

Actually, I probably should really avoid both the terms new and newer in
any communication now.  They might send very wrong signals to
distributors and users.
-- 
Stefan Richter
-=====-==-=- =--- ---==
http://arcgraph.de/sr/



