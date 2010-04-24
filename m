Subject: Re: [PATCH] Fixed tlabel exhaustion problem
From: Peter Hurley <phurley@charter.net>
In-Reply-To: <4BD24127.7010106@s5r6.in-berlin.de>
References: <1272065245-10192-1-git-send-email-phurley@charter.net>
	<4BD24127.7010106@s5r6.in-berlin.de>
Date: Sat, 24 Apr 2010 08:21:39 -0400
Message-ID: <1272111699.3190.2504.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2010-04-24 at 02:53 +0200, Stefan Richter wrote:
> Peter Hurley wrote:
> > fw_core_handle_response() was not properly clearing tlabel_mask. This
> > was resulting in premature tlabel exhaustion.
> 
> When I commit this, may I add "Signed-off-by: Peter Hurley
> <phurley@charter.net>" in line with
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/SubmittingPatches;h=72651f788f4e3536149ef5e7ddfbed96a8f14d2f#l286
> ?

Of course. I'll make sure to include that in the future.

> Good find.

Thanks.

> AFAIU, we still need to fix the fw_send_request() mod_timer() induced
> DoS bug though.

Yes. Unfortunately, this is trickier than at first appears. The problem
with just moving it (as the comment indicates) is that it races with
fw_flush_transactions() - ie, it would be bad if the timer expired just
after fw_send_request() successfully allocates a tlabel.

My initial thought here is that maybe protecting the transaction_list
and tlabel manipulation with critical sections isn't the right way. I
need to spend some time thinking about this but my initial thoughts here
are that locked updates to tlabel_mask in conjunction with resetting the
timer *only* in fw_flush_transactions() may be the solution. There are
definitely some hurdles to go this way though.

On a side note, I'm also wondering if there's a way to early-out ioctl
requests that don't match generations? The client can be out-of-sync for
quite some time and the whole while sending requests that go all the way
up to at_context_queue_packet() - including allocating AT descriptors.

I'll let you know when I've made some progress on the timer problem.

Regards,

Peter





