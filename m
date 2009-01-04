Date: Sat, 3 Jan 2009 21:18:43 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [PATCH 2/2] ieee1934: dv1394 interrupt enabling/disabling
	broken on big-endian
Message-Id: <20090103211843.d36d252f.billfink@mindspring.com>
In-Reply-To: <495F976C.8030105@s5r6.in-berlin.de>
References: <1229210489.11257.16.camel@brick>
	<4944561D.4010608@s5r6.in-berlin.de>
	<20081213204137.d150645c.billfink@mindspring.com>
	<49446923.5040606@s5r6.in-berlin.de>
	<20081223172300.5bd19846.billfink@mindspring.com>
	<20081225220244.1eacb39d.billfink@mindspring.com>
	<495F976C.8030105@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Harvey Harrison <harvey.harrison@gmail.com>

On Sat, 03 Jan 2009, Stefan Richter wrote:

> Bill Fink wrote on 2008-12-26:
> > Good news.  I finally got a chance to test the patch on my kernel,
> > and live DV viewing using xine still worked fine.
> 
> Thanks a lot.  If you don't mind, I'll add "Tested-by: Bill Fink
> <billfink@mindspring.com>" to the changelog when I enqueue this for
> Linus, and add a note that it actually worked for you before as well as
> after this patch.

That's fine.  Although I admit to being mystified how it works both
before and after the patch, since the cpu_to_le32() calls that were
added should result in byte swapping on PPC that wasn't being done
before.  I guess that either the code paths involved aren't actually
being triggered by my xine DV viewing, or there's some fortuitous
palindromic setting of bits.

						-Bill



