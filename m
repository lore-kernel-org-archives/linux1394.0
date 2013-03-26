Message-ID: <1364326282.3866.30.camel@thor.lan>
Subject: Re: [PATCH 2/3] firewire: Improve bus reset error messages
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 26 Mar 2013 15:31:22 -0400
In-Reply-To: <20130326202127.690c7a02@stein>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
	<1364313248-3701-2-git-send-email-peter@hurleysoftware.com>
	<20130326202127.690c7a02@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-26 at 20:21 +0100, Stefan Richter wrote:
> On Mar 26 Peter Hurley wrote:
> > Many of the error messages possible from bus_reset_work() do not
> > contain enough information to distinguish which error condition
> > occurred nor enough information to evaluate the error afterwards.
> > 
> > Differentiate all error conditions in bus_reset_work(); add
> > additional information to make error diagnosis possible.
> 
> OK.
> 
> > Several of the static messages are unnecessarily long, requiring
> > multiple code lines per message. Shorten these.
> 
> Not a good idea if it can be avoided.  Folks see kernel messages in the
> log, try to look them up in the kernel source, but don't find them if
> runtime and source are some versions apart.

I will leave these alone then.

> > Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> > ---
> >  drivers/firewire/ohci.c | 35 ++++++++++++++++-------------------
> >  1 file changed, 16 insertions(+), 19 deletions(-)
> > 
> [...]
> > @@ -1895,7 +1893,8 @@ static void bus_reset_work(struct work_struct *work)
> >  	rmb();
> >  
> >  	for (i = 1, j = 0; j < self_id_count; i += 2, j++) {
> > -		if (ohci->self_id_cpu[i] != ~ohci->self_id_cpu[i + 1]) {
> > +		u32 id = ohci->self_id_cpu[i];
> > +		if (id != ~ohci->self_id_cpu[i + 1]) {
> >  			/*
> >  			 * If the invalid data looks like a cycle start packet,
> [...]
> 
> Stylistic nit:  There is a blank line missing after u32 id is declared.

I'll fix that.





