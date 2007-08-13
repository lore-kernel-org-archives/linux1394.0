Subject: Re: [PATCH] firewire: fw-sbp2: expose module parameter for workarounds
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <46C07D49.201@s5r6.in-berlin.de>
References: <tkrat.128b6cd04d78e9ad@s5r6.in-berlin.de>
	<tkrat.b88a935a93c51396@s5r6.in-berlin.de>
	<tkrat.ac7ba17e2d67f7b0@s5r6.in-berlin.de>
	<1187015217.15809.6.camel@hinata.boston.redhat.com>
	<46C07D49.201@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 12:10:48 -0400
Message-Id: <1187021448.15991.3.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2007-08-13 at 17:48 +0200, Stefan Richter wrote:
> Kristian Høgsberg wrote:
> > One stylistic
> > nit: instead of making the table walk conditional on
> > !(w & SBP2_WORKAROUND_OVERRIDE), I'd just assign the table workarounds
> > to table_w and have a
> > 
> >   if (!(w & SBP2_WORKAROUND_OVERRIDE))
> >     w |= table_w;
> > 
> > after the walk, which avoid the extra indent level and keeps the code
> > simpler.
> 
> How about this:
> 
> 	if (w & SBP2_WORKAROUND_OVERRIDE)
> 		goto out;
> 
> 	for (i = 0; ...)
> 		...
> 
>  out:
> 	print message and copy the result
> 
> It's 1970s style but quite readable and still economic.
> 
> Another solution without extra indentation, but less readable:
> 
> 	i = w & SBP2_WORKAROUND_OVERRIDE ?
> 		0 : ARRAY_SIZE(sbp2_workarounds_table);
> 
> 	while (i--)
> 		...
> 

It sounds like you're worried about the overhead of walking the
workarounds list? ;)  I like the concept of collecting user provided
workarounds and then quirk list workarounds and then combining those as
specified.  Anyway, it's details, pick your favorite :)\

Kristian





