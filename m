From: Ben Collins <bcollins@debian.org>
Subject: Re: Extended Config ROM problem
Message-ID: <20040524163043.GN1286@phunnypharm.org>
References: <20040524081039.99507.qmail@web21101.mail.yahoo.com> <1085413292.30358.72.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1085413292.30358.72.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 24 10:02:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: "Phani Babu G." <phani_babu_99@yahoo.com>, linux1394-devel@lists.sourceforge.net

On Mon, May 24, 2004 at 08:41:32AM -0700, Steve Kinneberg wrote:
> On Mon, 2004-05-24 at 01:10, Phani Babu G. wrote:
> > Hi Steve,
> >  
> > The fix didn't work. 
> >  
> > The call to csr1212_rom_cache_malloc() in csr1212_append_new_cache()
> > fails. The problem goes off after changing CSR1212_EXTENDED_ROM_SIZE.
> 
> Interesting.  The only what csr1212_rom_cache_malloc() can fail is if
> the underlying memory allocation fails.  Decreasing
> CSR1212_EXTENDED_ROM_SIZE will increase the probability that the malloc
> will succeed.  Perhaps I should look into automatically decreasing the
> allocation size if the larger allocation attempts fail.

Yeah, that's 256k. Pretty big allocation. I think with MMU capable
arch's the maximum allocation for kmalloc is 128k. Looks like you'll
need vmalloc for this.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



