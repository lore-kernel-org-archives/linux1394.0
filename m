Subject: Re: [Freebob-devel] [linux-audio-dev] ieee1394 deadlock	on	RT	kernels
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <44A184FF.7090501@joow.be>
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>
	<449F96B2.1000807@joow.be> <1151330936.2872.129.camel@grayson>
	<449FF461.908@joow.be> <1151337451.26257.62.camel@mindpipe>
	<44A02FF8.3030901@joow.be> <1151349863.26257.123.camel@mindpipe>
	<44A03908.3050803@joow.be> <1151351871.26257.132.camel@mindpipe>
	<44A044FD.6020201@joow.be> <1151421832.2899.23.camel@mindpipe>
	<44A184FF.7090501@joow.be>
Date: Tue, 27 Jun 2006 15:30:20 -0400
Message-Id: <1151436620.2899.99.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Ben Collins <bcollins@ubuntu.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, stefanr@s5r6.in-berlin.de, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

On Tue, 2006-06-27 at 21:20 +0200, Pieter Palmers wrote:
> Lee Revell wrote:
> > On Mon, 2006-06-26 at 22:35 +0200, Pieter Palmers wrote:
> >> Another strange thing is: why doesn't the tasklet finish, so that it
> >> can be 'unscheduled'? I have my IRQ priorities higher than any other
> >> RT threads, so I would expect that the tasklet can finish. Or is 
> >> tasklet_kill not-preemtible? that would be very strange as I would 
> >> expect that busy waiting on something in a non-preemptible code path
> >> on a single-cpu system always deadlocks. 
> > 
> > When are you going to report this to Ingo + LKML + the other -rt
> > developers?
> > 
> After I do the printk testing to pinpoint the problem a little more 
> precise (as you suggested yesterday).
> 
> However, I didn't feel like iterating through the recompile 
> kernel/crash/reboot cycle even more yesterday.
> 
> Is there any underlying reason for this question?

Only that you seem to have found a bug in -rt and I'd like to get it
fixed.

Lee




