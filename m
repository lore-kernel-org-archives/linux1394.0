Message-ID: <5491B099.6020301@gmail.com>
Date: Wed, 17 Dec 2014 11:34:33 -0500
From: nick <xerofoify@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] drivers:firewire: Add proper if statement check for if
	user_length is not less then length in nosy.c for the function,
	packet_buffer_get
References: <1418760055-24358-1-git-send-email-xerofoify@gmail.com>
	<54914A28.3060603@ladisch.de>
In-Reply-To: <54914A28.3060603@ladisch.de>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens,
Fair enough, my commit message was wrong. I don't have the hardware so it's hard to test for 
me, and I need to have tested this much better.
Nick 

On 2014-12-17 04:17 AM, Clemens Ladisch wrote:
> Nicholas Krause wrote:
>> Adds proper if statement check to see if user_length is not larger then length in the function,packet_buffer_get.  If the user_length is not larger we return -EMGSIZE as we cannot
>> continue and must return a code error to the caller of the function,packet_buffer_get.
> 
> The patch title does not conform to the subsystem standards, and neither
> the title nor the commit message are formatted properly.
> 
> Whether aborting on an attempt to read into a too-short buffer is a good
> idea is debatable in view of the POSIX semantics of read(); in any case,
> EMSGSIZE is the wrong error code.
> 
> You did not test this change, nor did you mention this.
> 
>> Signed-off-by: Nicholas Krause <xerofoify@gmail.com>
> 
> All the reasons why you've been banned from LKML [1][2][3] still apply.
> 
> 
> Regards,
> Clemens
> 
> 
> [1] https://lkml.org/lkml/2014/8/4/206
> [2] http://lists.kernelnewbies.org/pipermail/kernelnewbies/2014-December/012934.html
> [3] http://lists.kernelnewbies.org/pipermail/kernelnewbies/2014-December/012938.html
> 
> 
>> ---
>>  drivers/firewire/nosy.c | 6 +++---
>>  1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/firewire/nosy.c b/drivers/firewire/nosy.c
>> index 76b2d39..53dc01e 100644
>> --- a/drivers/firewire/nosy.c
>> +++ b/drivers/firewire/nosy.c
>> @@ -160,11 +160,11 @@ packet_buffer_get(struct client *client, char __user *data, size_t user_length)
>>  	if (atomic_read(&buffer->size) == 0)
>>  		return -ENODEV;
>>
>> -	/* FIXME: Check length <= user_length. */
>> -
>>  	end = buffer->data + buffer->capacity;
>>  	length = buffer->head->length;
>> -
>> +
>> +	if (length > user_length)
>> +		return -EMSGSIZE;
>>  	if (&buffer->head->data[length] < end) {
>>  		if (copy_to_user(data, buffer->head->data, length))
>>  			return -EFAULT;



