Message-ID: <43F09C85.1050304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ohci1394: cleanup the "Unexpected PCI resource length"
 warning.
References: <20060213041434.GH3072@conscoop.ottawa.on.ca>
In-Reply-To: <20060213041434.GH3072@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 06:53:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> This warning happens in practice because the resource length reported by
> the chipset is too large.  This is not actually a problem, so don't warn
> about it.  If it happens to be too small, warn about that, but with
> a different message so people who are used to ignoring the old message
> don't.

Definitely.

...
> +		PRINT(KERN_WARNING, "PCI resource length of %lx too small!",
>  		      pci_resource_len(dev, 0));

What about 0x%lx or %ld as format string?
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



