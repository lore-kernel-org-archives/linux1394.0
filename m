Date: Sat, 15 Feb 2014 17:41:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140215174125.1f01f577@stein>
In-Reply-To: <52FF807A.9070807@hurleysoftware.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<52FE6661.5030207@hurleysoftware.com>
	<20140214220717.36cb8ebe@stein>
	<52FF807A.9070807@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 15 Peter Hurley wrote:
> On 02/14/2014 04:07 PM, Stefan Richter wrote:
> > As I argued earlier, we must not destroy and recreate those devices.
> > This is about issues like losing a mounted filesystem when we shouldn't.
> 
> Hi Stefan,
> 
> I never saw your reply email to Stephan detailing these reasons (until
> reading it today while going back through the SourceForge website list
> archives).
> 
> Apologies for poorly re-hashing your comprehensive coverage of why
> devices can't be scrapped.

No apologies needed, I think.

BTW, the changelog from when lookup_existing_device() was added
(https://git.kernel.org/linus/3d36a0df3b4) describes in which situations
devices appear to (or really do) go away and come back shortly
thereafter.  But it does not tell explicitly why this is "optimized" into
a revival + update, nor does the code.  So it is easily mistaken for an
optimization, while it is meant for application layer stability.

> Did anyone submit a fix for lookup_existing_devices() when the device
> has already been resurrected (ie., is already FW_DEVICE_RUNNING)?

No.

> Regards,
> Peter Hurley
> 
> PS - SourceForge's archive email interface is almost totally broken.
>       The years are not listed in order, the default view shows a
>       mixed timeline, the threaded view advances one thread at time
>       for "next messages". Terrible.

Yes, sf.net's list archives are pretty much worthless.  But there are also
http://marc.info/?l=linux1394-devel
http://news.gmane.org/gmane.linux.kernel.firewire.devel
and
http://marc.info/?l=linux1394-user
http://news.gmane.org/gmane.linux.kernel.firewire.user
-- 
Stefan Richter
-=====-====- --=- -====
http://arcgraph.de/sr/



