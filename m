Subject: Re: [Freebob-devel] [linux-audio-dev] ieee1394 deadlock on RT	kernels
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <44A044FD.6020201@joow.be>
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>
	<449F96B2.1000807@joow.be> <1151330936.2872.129.camel@grayson>
	<449FF461.908@joow.be> <1151337451.26257.62.camel@mindpipe>
	<44A02FF8.3030901@joow.be> <1151349863.26257.123.camel@mindpipe>
	<44A03908.3050803@joow.be> <1151351871.26257.132.camel@mindpipe>
	<44A044FD.6020201@joow.be>
Date: Mon, 26 Jun 2006 17:05:31 -0400
Message-Id: <1151355932.26257.144.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Ben Collins <bcollins@ubuntu.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, stefanr@s5r6.in-berlin.de, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

On Mon, 2006-06-26 at 22:35 +0200, Pieter Palmers wrote:
> because you are not allowed to yield() in an RT context?
> 
> I wish I had been a little more elaborate on my initial mail, as it 
> would have saved us some time, and communication troubles (on my part 
> that is). I already spotted the msleep() change in the patch, and I 
> already tried reverting it. That gives you a nice new panic message, 
> something like 'BUG: yield()'ing in ...'.
> 
> I'm wondering why a patched, but not 'complete preemption' configured 
> kernel works fine. This change is present in them too, so it probably 
> has something to do with the msleep() implementation. 

Because I suspect that the change to tasklet_unlock_wait() was actually
responsible.

Did you add a printk() yet as I suggested in my last mail?

Once you add a printk to verify that it hangs in the while loop in
tasklet_unlock_wait() I think you have enough information for a bug
report.

Lee




