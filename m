Message-ID: <52FF807A.9070807@hurleysoftware.com>
Date: Sat, 15 Feb 2014 09:58:02 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>	<52FE6661.5030207@hurleysoftware.com>
	<20140214220717.36cb8ebe@stein>
In-Reply-To: <20140214220717.36cb8ebe@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 02/14/2014 04:07 PM, Stefan Richter wrote:
> As I argued earlier, we must not destroy and recreate those devices.
> This is about issues like losing a mounted filesystem when we shouldn't.

Hi Stefan,

I never saw your reply email to Stephan detailing these reasons (until
reading it today while going back through the SourceForge website list
archives).

Apologies for poorly re-hashing your comprehensive coverage of why
devices can't be scrapped.

Did anyone submit a fix for lookup_existing_devices() when the device
has already been resurrected (ie., is already FW_DEVICE_RUNNING)?

Regards,
Peter Hurley

PS - SourceForge's archive email interface is almost totally broken.
      The years are not listed in order, the default view shows a
      mixed timeline, the threaded view advances one thread at time
      for "next messages". Terrible.



