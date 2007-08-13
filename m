Message-ID: <46C07D49.201@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 17:48:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: expose module parameter for workarounds
References: <tkrat.128b6cd04d78e9ad@s5r6.in-berlin.de>	
	<tkrat.b88a935a93c51396@s5r6.in-berlin.de>	
	<tkrat.ac7ba17e2d67f7b0@s5r6.in-berlin.de>
	<1187015217.15809.6.camel@hinata.boston.redhat.com>
In-Reply-To: <1187015217.15809.6.camel@hinata.boston.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> One stylistic
> nit: instead of making the table walk conditional on
> !(w & SBP2_WORKAROUND_OVERRIDE), I'd just assign the table workarounds
> to table_w and have a
> 
>   if (!(w & SBP2_WORKAROUND_OVERRIDE))
>     w |= table_w;
> 
> after the walk, which avoid the extra indent level and keeps the code
> simpler.

How about this:

	if (w & SBP2_WORKAROUND_OVERRIDE)
		goto out;

	for (i = 0; ...)
		...

 out:
	print message and copy the result

It's 1970s style but quite readable and still economic.

Another solution without extra indentation, but less readable:

	i = w & SBP2_WORKAROUND_OVERRIDE ?
		0 : ARRAY_SIZE(sbp2_workarounds_table);

	while (i--)
		...

-- 
Stefan Richter
-=====-=-=== =--- -==-=
http://arcgraph.de/sr/



