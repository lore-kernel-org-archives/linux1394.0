Subject: Re: (forw) Re: Problem with dv1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021108172502.A10052@morpheus>
References: <20021108172502.A10052@morpheus>
Message-Id: <1036810115.7480.15.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  8 18:57:54 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-11-08 at 17:25, Dan Maas wrote:
> Thanks Piergiorgio, this is a very good bug report.

yes, it is.
 
> It looks like you saw a buffer overrun in the reception code. I've
> forwarded your message to Dan Dennedy, who handles the reception side
> of dv1394 (as well as the linux1394-devel list).
> 
> Dan, it looks to me like the segfault occurred in memcpy() inside
> frame_put_packet(). Perhaps we need to be more careful about
> sanity-checking the DIF block indices?

Could be.
 
> The only other possibility I can imagine is an initialization or
> shutdown race condition- maybe the ir_tasklet ran before the
> frame->data pointers were set up, or after they were zeroed in
> shutdown(). (we had a bug of this kind once earlier).

I wonder if this is the same bug I see when I reload the module and
attempt to use it.

I will analyze this.





