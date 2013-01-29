Date: Tue, 29 Jan 2013 16:52:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] staging/fwserial: Fix endian issue in unit directory.
Message-ID: <20130129165243.275906b6@stein>
In-Reply-To: <5107EA5B.2000704@linux-ipv6.org>
References: <510744CA.5030109@linux-ipv6.org> <20130129090817.188c85d5@stein>
	<1359468630.4474.160.camel@thor.lan>
	<5107EA5B.2000704@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, Greg Kroah-Hartmann <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Jan 30 YOSHIFUJI Hideaki wrote:
> Peter Hurley wrote:
> > [cc'ing Greg Kroah-Hartmann]
> > 
> > On Tue, 2013-01-29 at 09:08 +0100, Stefan Richter wrote:
> >> On Jan 29 YOSHIFUJI Hideaki wrote:
> :
> >> Nope, this should have been an array of u32 from the beginning.  There is
> >> no need to start messing around with #ifdef here.
> > 
> > Ok. How about this?
> > 
> > --- >% ---
> > Subject: [PATCH] staging/fwserial: Fix endian issue in unit directory
> > 
> > 
> > Reported-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
> > Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> 
> I'm fine with it.
> Thanks.
> 
> --yoshfuji

Yes, looks good to me too.
-- 
Stefan Richter
-=====-===-= ---= ===-=
http://arcgraph.de/sr/



