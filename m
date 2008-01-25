Message-ID: <479A6585.9040609@s5r6.in-berlin.de>
Date: Fri, 25 Jan 2008 23:41:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] Use device-provided orb timeout for login attempts
References: <200801251319.50596.jwilson@redhat.com>
	<200801251340.29581.jwilson@redhat.com>
In-Reply-To: <200801251340.29581.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
>> - Should we bother with the notification if we override the timeout
>>   value provided by the device config rom?

I think so, yes.

> +		rom_timeout = lu->tgt->mgt_orb_timeout * 500; /* in ms */
> +		timeout = MIN(SBP2_MAX_LOGIN_ORB_TIMEOUT,
> +			      MAX(rom_timeout, SBP2_MIN_LOGIN_ORB_TIMEOUT));
> +		if (rom_timeout != timeout)
> +			fw_notify("Device config rom gave us a %ds management "
> +				  "ORB timeout, overriding to %ds\n",
> +				  rom_timeout / 1000, timeout / 1000);

Maybe we don't need to print the original and chosen value though.  If
we are really interested in it, we could ask a reporter for the
config_rom file from sysfs.

On the other hand, mentioning fw_device.bus_id in the message might be
handy.
-- 
Stefan Richter
-=====-==--- ---= ==--=
http://arcgraph.de/sr/



