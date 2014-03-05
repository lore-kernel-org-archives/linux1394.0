Message-ID: <531738F2.2020308@hurleysoftware.com>
Date: Wed, 05 Mar 2014 09:47:14 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: replace msleep(1) by usleep_range in
	software_reset
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>
	<20140302163511.342b13da@stein> <20140302163608.0e9bad78@stein>
In-Reply-To: <20140302163608.0e9bad78@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 10:36 AM, Stefan Richter wrote:
> msleep(1) will typically sleep a lot longer than expected,
> see Documentation/timers/timers-howto.txt.
>
> With usleep_range, we know what we will get.
> The range can be rather lax; precision is not required here.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>   drivers/firewire/ohci.c |    2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2183,17 +2183,17 @@ static int software_reset(struct fw_ohci
>   	for (i = 0; i < 500; i++) {
>   		val = reg_read(ohci, OHCI1394_HCControlSet);
>   		if (!~val)
>   			return -ENODEV; /* Card was ejected. */
>
>   		if (!(val & OHCI1394_HCControl_softReset))
>   			return 0;
>
> -		msleep(1);
> +		usleep_range(1000, 2000);

If the scheduler wakes up at 999us, this will continue to sleep until either
the scheduler wakes again or the hpet timer goes off at 2000us.

If I understand this change correctly, you're hoping to catch the natural
scheduler wake for CONFIG_HZ=1000, but what about other CONFIG_HZ settings?

I think maybe doing this as a time_after() conditional rather than 500x 1ms sleeps.
That way regardless of the CONFIG_HZ setting, no more than 1/2 sec. elapses, and
only scheduler wakes recheck this.

>   	}
>
>   	return -EBUSY;
>   }
>
>   static void copy_config_rom(__be32 *dest, const __be32 *src, size_t length)
>   {
>   	size_t size = length * 4;

Regards,
Peter Hurley




