From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 needs a hack
Message-ID: <20050713163119.GA16665@phunnypharm.org>
References: <smsovjj2.1121066022.9737200.khali@localhost> <42D2AC3B.4040800@s5r6.in-berlin.de> <20050711181616.GE8186@phunnypharm.org> <42D2C189.1060507@s5r6.in-berlin.de> <1121132670.6688.7.camel@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <1121132670.6688.7.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 13 09:32:32 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Redid the fix so that it looks like min(host_max, 2048).

This should give us a the correct workaround.

On Mon, Jul 11, 2005 at 06:44:30PM -0700, Steve Kinneberg wrote:
> On Mon, 2005-07-11 at 20:59 +0200, Stefan Richter wrote:
> > Ben Collins wrote:
> > > I appled the workaround to the linux1394 repo with a note.
> > 
> > Does 2048 always work? There are S400 cards with max async payload
> > of 1024 bytes.
> 
> There are OHCI chips out there that can only handle 1024 byte async
> packets at S400.  When I was working on eth1394, I had access to one.
> They are quite old now as most newer OHCI chips implement internal FIFOs
> that can hold multiple 2048 (or 4096 byte for 1394b) I believe.
> 
> 
> -- 
> Steve Kinneberg
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



