Message-ID: <4894A869.7070800@s5r6.in-berlin.de>
Date: Sat, 02 Aug 2008 20:33:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Preserve response data alignment bug when it
	is harmless
References: <1217395274.6092.18.camel@pisces.mit.edu>	
	<48900C13.8070604@s5r6.in-berlin.de>
	<1217400385.6092.22.camel@pisces.mit.edu>
In-Reply-To: <1217400385.6092.22.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Wed, 2008-07-30 at 08:37 +0200, Stefan Richter wrote:
> 
>> I'll mangle your patch to conform with
>> 	/*
>> 	 * The kernel's canonical
>> 	 * multiline comment style
>> 	 */
>>
> 
> Oops, sorry -- please mangle.

I just mentioned it so that nobody wonders about whitespace differences 
when he looks at the git tree.  I don't mind to receive occasional 
patches with few deviations from the current coding style.  The style 
guide has become so voluminous over the years that only fanatic 
followers of it still know its details.  (I probably don't know them 
all, even though I suspect myself to be a fanatic...)

>>> +	if (sizeof(*r) >= offsetof(struct fw_cdev_event_response, data) +
>>> +			r->length)
>> I wonder, is there any form in which the condition is easier to grasp?
>>
>> 	if (r->length <= sizeof(*r) - offsetof(typeof(*r), data))
>>
> 
> Yes, I agree, that's easier to read.
> 
> -David
> 

It's now in linux1394-2.6.git#fixes, soon to become #for-linus.  Thanks,
-- 
Stefan Richter
-=====-==--- =--- ---=-
http://arcgraph.de/sr/



