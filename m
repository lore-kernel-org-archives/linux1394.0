From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [patch] firewire: Try #2.1: add support for ISO
	=?iso-8859-1?q?resource=09management?=
Date: Sun, 8 Jun 2008 22:28:32 -0400
References: <200806061245.21292.jwilson@redhat.com>
	<200806062128.14498.jwilson@redhat.com>
	<484A395E.7010004@s5r6.in-berlin.de>
In-Reply-To: <484A395E.7010004@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200806082228.32601.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Pete Zaitcev <zaitcev@redhat.com>

On Saturday 07 June 2008 03:31:42 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > On Friday 06 June 2008 12:45:21 pm Jarod Wilson wrote:
> >> +               a->lock_data[1] = cpu_to_be32(be32_to_cpu(lout) & ~1);
> >
> > I forgot! I especially wanted to point out this line. Its super-neato. :)
> >
> > Take lout, flip it to cpu-ending and & it with 0, then flip it to
> > big-ending and store it in lock_data[1]... Why not just 'a->lock_data[1]
> > = 0;'? :)
>
> No, the line results in
> 	a->lock_data[1] = lout & cpu_to_be32(0xfffffffe);
> You saw a ~-1. :-)

D'oh, yeah, I'm confuzzled again. Didn't take the fact there are 32 bits 
there, the first 31 of which would be 0 in that case, so 32-bit ~1 is indeed 
fffffffe, as Stefan pointed out, not 0. Jay, pardon my stupidity. :)

-- 
Jarod Wilson
jwilson@redhat.com



