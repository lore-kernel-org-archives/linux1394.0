Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4A7C34A6.3030306@s5r6.in-berlin.de>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 07:48:08 -0700
Message-Id: <1249656488.3886.36.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2009-08-07 at 16:05 +0200, Stefan Richter wrote:
> Anyhow.  We should find out whether there are real performance benefits 
> of dual buffer mode (when it works).  Depending on the outcome, we 
> should remove dual buffer IR from firewire-ohci.

IIRC, the purpose of dual buffer was never performance improvements.  It
was helpful because it allowed you to strip header from payload without
needing to know the size of packets in advance.

packet-per-buffer allows you to split the packets, but you need to know
their exact size in advance in order for the resulting payloads to be
put in contiguous memory.

buffer-fill allows contiguous memory without knowing the packet sizes,
but does not allow splitting of headers.

That said, I know of no application that actually needs packet splitting
and doesn't already know the packet sizes in advance.  IIDC cameras, for
example, have fixed packet sizes.

I am in favor of making packet-per-buffer the default.  We can still
provide dual-buffer as an explicit option from userspace that would be
usable at your own risk.

-David




