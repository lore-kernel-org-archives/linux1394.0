Subject: Re: Fw: PROBLEM: oops with ieee1394 + alsa
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050203164837.56564a45.akpm@osdl.org>
References: <20050203164837.56564a45.akpm@osdl.org>
Message-Id: <1107528413.13371.19.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 06:53:20 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Kirsch <kirsch@euc.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Alexander, can you provide your program to test this?

On Thu, 2005-02-03 at 16:48 -0800, Andrew Morton wrote:
> 
> Begin forwarded message:
> 
> Date: Sun, 30 Jan 2005 23:09:45 +0100
> From: Alexander Kirsch <kirsch@euc.de>
> To: linux-kernel@vger.kernel.org
> Subject: PROBLEM: oops with ieee1394 + alsa
> 
> 
> Hello Developers,
> 
> I receive kernel oops messages after including alsa sound api functions 
> in my program wich receives and displays videostreams from two ieee1394
> videocameras with libdc1394. 
> 
> videostreaming and alsa audio output work fine on their own, but together it 
> seems as if the dma-controlling becomes somehow confused on the kernel-level,
> upgrading from kernel 2.6.5 to current 2.6.10 did not help.
> my program runs for about 1 second before it crashes with
> 
> (dc1394_capture.c) VIDEO1394_IOC_LISTEN_WAIT/POLL_BUFFER ioctl failed!
> (dc1394_capture.c) VIDEO1394_IOC_LISTEN_QUEUE_BUFFER failed in done with buffer!
> segmentation fault
> 
> and the kernelmessages as shown in the attachment. 
> trying to start my prog again fails - only reboot enables the program to run briefly again.
> unfortunately i cannot send my two cameras with this mail to try out the problem ..
> 
> greetings,
> alex
>  
> 
> 
> 




