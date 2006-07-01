Message-ID: <44A6423B.2000505@joow.be>
Date: Sat, 01 Jul 2006 11:36:59 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] [linux-audio-dev] ieee1394	deadlock	on	RT	kernels
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>	
	<449F96B2.1000807@joow.be> <1151330936.2872.129.camel@grayson>	
	<449FF461.908@joow.be> <1151337451.26257.62.camel@mindpipe>	
	<44A02FF8.3030901@joow.be> <1151349863.26257.123.camel@mindpipe>	
	<44A03908.3050803@joow.be> <1151351871.26257.132.camel@mindpipe>	
	<44A044FD.6020201@joow.be> <1151421832.2899.23.camel@mindpipe>	
	<44A184FF.7090501@joow.be> <1151603276.22380.30.camel@mindpipe>
In-Reply-To: <1151603276.22380.30.camel@mindpipe>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: Ben Collins <bcollins@ubuntu.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, stefanr@s5r6.in-berlin.de, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Lee Revell wrote:
> On Tue, 2006-06-27 at 21:20 +0200, Pieter Palmers wrote:
> 
>>Lee Revell wrote:
>>
>>>On Mon, 2006-06-26 at 22:35 +0200, Pieter Palmers wrote:
>>>
>>>>Another strange thing is: why doesn't the tasklet finish, so that it
>>>>can be 'unscheduled'? I have my IRQ priorities higher than any other
>>>>RT threads, so I would expect that the tasklet can finish. Or is 
>>>>tasklet_kill not-preemtible? that would be very strange as I would 
>>>>expect that busy waiting on something in a non-preemptible code path
>>>>on a single-cpu system always deadlocks. 
>>>
>>>When are you going to report this to Ingo + LKML + the other -rt
>>>developers?
>>>
>>
>>After I do the printk testing to pinpoint the problem a little more 
>>precise (as you suggested yesterday).
>>
>>However, I didn't feel like iterating through the recompile 
>>kernel/crash/reboot cycle even more yesterday.
>>
>>Is there any underlying reason for this question?
> 
> 
> Any news on this?
> 
Due to a rock festival from June 29 till July 2, I won't be submitting 
anything before July 3rd.

Btw: where do I submit this?

Pieter



