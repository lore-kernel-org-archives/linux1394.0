Subject: Re: eth1394 needs a hack
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <42D2C189.1060507@s5r6.in-berlin.de>
References: <smsovjj2.1121066022.9737200.khali@localhost>
	 <42D2AC3B.4040800@s5r6.in-berlin.de>
	 <20050711181616.GE8186@phunnypharm.org>
	 <42D2C189.1060507@s5r6.in-berlin.de>
Message-Id: <1121132670.6688.7.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 18:45:40 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

On Mon, 2005-07-11 at 20:59 +0200, Stefan Richter wrote:
> Ben Collins wrote:
> > I appled the workaround to the linux1394 repo with a note.
> 
> Does 2048 always work? There are S400 cards with max async payload
> of 1024 bytes.

There are OHCI chips out there that can only handle 1024 byte async
packets at S400.  When I was working on eth1394, I had access to one.
They are quite old now as most newer OHCI chips implement internal FIFOs
that can hold multiple 2048 (or 4096 byte for 1394b) I believe.


-- 
Steve Kinneberg





