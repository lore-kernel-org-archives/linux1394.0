Subject: Re: Extended Config ROM problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040531131835.GA11453@phunnypharm.org>
References: <20040524081039.99507.qmail@web21101.mail.yahoo.com>
	 <1085961334.2600.43.camel@dell>  <20040531131835.GA11453@phunnypharm.org>
Message-Id: <1086023337.2595.59.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 10:10:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-05-31 at 06:18, Ben Collins wrote:
> > I've committed another change (revision 1220) that should fix the
> > problems with the Extended ROM.  I checked it with a 2.6 kernel and the
> > trunk line.  I don't have access to a 2.4 system at the moment, but it
> > should work for that too with the config-rom-2.4 branch.  The trunk line
> > changes uses vmalloc as Ben suggested, however, the config-rom-2.4
> > version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K.  Note that the
> > config-rom-2.4 branch is not an official release branch, but rather a
> > development branch that may not always get the latest updates.
> 
> Maybe it would be better to have a CSR1212_MALLOC and a
> CSR1212_MALLOC_EXT define, and use vmalloc only for the latter. Is that
> possible? I think the idea is to limit the use of vmalloc only where
> it's needed (really small and frequent use of vmalloc sounds wasteful
> and slow).

The data area of all leaf nodes would need to be allocated with vmalloc
as well since leaf nodes can be as large as 256K.  Also, I'm not really
convinced of frequent allocations in normal csr1212 use.  The ConfigROM
is something that really shouldn't be changing once setup and
allocations only occur when entries are added.

I just realized that I need to add semaphore protection for the
ConfigROM image generation to prevent reads of the ConfigROM while it is
changing.  I'm not sure if its better to add the protection to csr1212
itself or require the code that uses csr1212 to provide the protection. 
Adding it to csr1212 makes it more transparent but adds more kernel vs.
user space code.

-- 
Steve Kinneberg




