Message-ID: <4BD2F237.8060004@s5r6.in-berlin.de>
Date: Sat, 24 Apr 2010 15:29:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fixed tlabel exhaustion problem
References: <1272065245-10192-1-git-send-email-phurley@charter.net>	
	<4BD24127.7010106@s5r6.in-berlin.de>
	<1272111699.3190.2504.camel@thor>
In-Reply-To: <1272111699.3190.2504.camel@thor>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> On Sat, 2010-04-24 at 02:53 +0200, Stefan Richter wrote:
>> Peter Hurley wrote:
>>> fw_core_handle_response() was not properly clearing tlabel_mask. This
>>> was resulting in premature tlabel exhaustion.

Committed to linux1394-2.6.git.

>> AFAIU, we still need to fix the fw_send_request() mod_timer() induced
>> DoS bug though.
[...]
> my initial thoughts here
> are that locked updates to tlabel_mask in conjunction with resetting the
> timer *only* in fw_flush_transactions() may be the solution. There are
> definitely some hurdles to go this way though.

I definitely want to work on this; I didn't start coding yet though (so
much to do, so little time) because it didn't look to me like a serious
problem in practice until your post.  However, since I'm chronically
short of time, I'm always glad if somebody else gets things done.

> On a side note, I'm also wondering if there's a way to early-out ioctl
> requests that don't match generations? The client can be out-of-sync for
> quite some time and the whole while sending requests that go all the way
> up to at_context_queue_packet() - including allocating AT descriptors.

The real, correct generation check can ultimately only be done deep down
in the OHCI driver with hardware assistance.  However, it could be
useful to put a preliminary check up front.  (Perhaps only in
core-cdev.c for userspace drivers because this is less likely to happen
in kernelspace drivers.)  If client_specified_generation !=
card's_last_known_current_generation, then it is for all practical
purposes also true with the real bus generation.

Still, if you want to add such a check, it should be understood (and
marked as such in the source) as a mere heuristic one that is only there
to optimize away some potentially costly operations for the border case
that the client initiates a series of transactions for a stale bus
generation.
-- 
Stefan Richter
-=====-==-=- -=-- ==---
http://arcgraph.de/sr/



