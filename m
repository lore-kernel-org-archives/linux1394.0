Message-ID: <4682CF0B.2020706@s5r6.in-berlin.de>
Date: Wed, 27 Jun 2007 22:56:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: trivial fixes to fw-sbp2.c
References: <20070627200433.GA20043@redhat.com>
In-Reply-To: <20070627200433.GA20043@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On my 2.6.18-based system, I can't compile fw-sbp2.c for ia-64 unless it
> explicitly includes linux/pci.h.  I don't know if later 2.6 kernels
> still have that requirement, but it doesn't seem to hurt.

This is most certainly a problem with ia64's header files.  fw-sbp2 is
supposed to not use any PCI API elements.

Could you please compile-test a 2.6.22-rc for ia64 without the include?
If there are errors with .22, we should have a closer look at the header
files.  If not, I ask you to retain the include as part of your .18
backport.

> The second fix is replacing a cast with a container_of().  As long as
> nobody reorders the structure elements, they do the same thing, but
> container_of() is more readable.

That's the right thing to do, thanks for fixing it.  I'll do this also
in complete_command_orb().
-- 
Stefan Richter
-=====-=-=== -==- ==-==
http://arcgraph.de/sr/



