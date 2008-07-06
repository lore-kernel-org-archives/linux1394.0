Message-ID: <27dd34e60807061212x25bd89b4x319d5866527d4950@mail.gmail.com>
Date: Sun, 6 Jul 2008 12:12:02 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [libraw1394 patch] Fix raw1394_read_cycle_timer after juju
	integration
In-Reply-To: <tkrat.2c6cf3bbd0cf6a0f@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.bef510e320235a97@s5r6.in-berlin.de>
	<tkrat.2c6cf3bbd0cf6a0f@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Jun 21, 2008 at 6:43 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Stefan Richter wrote:
>> --- a/src/dispatch.c
>> +++ b/src/dispatch.c
>> @@ -543,3 +543,14 @@ void raw1394_iso_shutdown(raw1394handle_t handle)
>>       else
>>               ieee1394_iso_shutdown(handle->mode.ieee1394);
>>  }
>> +
>> +int raw1394_read_cycle_timer(raw1394handle_t handle,
>> +                             u_int32_t *cycle_timer, u_int64_t *local_time)
>> +{
>> +     if (handle && handle->is_fw)
>> +             return fw_read_cycle_timer(handle->mode.fw,
>> +                     cycle_timer, local_time);
>> +     else
>> +             return ieee1394_read_cycle_timer(handle->mode.ieee1394,
>> +                     cycle_timer, local_time);
>> +}
>
> Hmm, why do we check for handle != NULL at all when it will crash in the
> else branch anyway?  (I blindly copied this from other functions in
> dispatch.c.)

Thanks for point this out. The most recent commit in my tree includes
correct handle validation and error reporting (where possible). Would
you mind taking a look?

-- 
+-DRD-+



