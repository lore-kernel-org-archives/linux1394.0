Subject: Re: Preemptible Kernel
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <48d5310c1c2a361e07a86b94b3cca51e@key.net>
References: <48d5310c1c2a361e07a86b94b3cca51e@key.net>
Message-Id: <1116265853.5555.6.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 10:59:24 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-05-13 at 10:40 -0700, Travis Griggs wrote:
> We experience conditions where with lots of reading and writing on the 
> isoch bus, we stall on the xmit context. I'd like to figure this out.
> 
> One question I have is if others are using the Preemptible Kernel 
> option when compiling their kernels/drivers? Does/should this option 
> have any effect either way on the behavior of the 
> ieee1394/ohci1394/raw1394 drivers?

I use Preempt, and I have not experienced issues, but it has been a
while since I have done any long duration transmission.





