Date: Fri, 8 Feb 2013 21:12:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: "BUG: scheduling while atomic" after "firewire-ohci: Register
	access failure"
Message-ID: <20130208211221.1819013b@stein>
In-Reply-To: <CABsUfvjre88xsHE6Y+n5FHdAvoDykV4bML52KTtUkuSbS0VWWA@mail.gmail.com>
References: <20130208153000.36ec6ce9@stein>
	<CABsUfvh5-7id7KFmZpNqpi_W=sddJcVtLBkTGWztg+XZ-_bbNw@mail.gmail.com>
	<CABsUfvjre88xsHE6Y+n5FHdAvoDykV4bML52KTtUkuSbS0VWWA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Levi Peterson <petersonlevi88@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 08 Levi Peterson wrote:
> I want to replace Ubuntu cause it has been acting strange since the update
> from 12.04 to 12.10 via the update manager. The live disc booted just fine
> on my other computer. I will try to get the entire screen. It took 10 boots
> just to get that. It normally would just freeze. Something funny, it will
> still boot the Ubuntu, but freezes upon any new installation attempt. My
> drive works just fine. I had just burnt a disc in my other Pc with it and
> switched so I could do the Zorin install. It goes through the entire boot
> process and when the main screen of the OS starts to boot and show screen
> icons is when it freezes.

--------

On Feb 08 Levi Peterson wrote:
> My friend, I believe I may have found the reason. Bad data transfer through
> a faulty SATA cable. I switched cables and it booted right up like a charm
> on first attempt. I was going through process of elimination trying to
> figure it out. Thank you for your time and I apologize if I have wasted it
> due to my own oversight.

Ah, OK, good to know that this was a (in hindsight) simple hardware issue
which could be rectified easily once the cause became clear.

Those preceding "firewire_ohci: Register access failure" messages could
nevertheless be a hint of another problem.  We had one or two reports in
the past according to which for example an inability to resume from
suspend was connected to those messages.  So, /if/ you still get strange
system behavior of some sort in the future and at the same time see these
firewire_ohci messages in /var/log/messages (which I think Ubuntu and
several other distributions use for kernel messages), you can and should
of course get back to linux1394-devel.  On the other hand, these register
access failure events could also be totally harmless.
-- 
Stefan Richter
-=====-===-= --=- -=---
http://arcgraph.de/sr/



