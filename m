From: Ben Collins <bcollins@debian.org>
Subject: Re: Extended Config ROM problem
Message-ID: <20040531131835.GA11453@phunnypharm.org>
References: <20040524081039.99507.qmail@web21101.mail.yahoo.com> <1085961334.2600.43.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1085961334.2600.43.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 06:58:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: "Phani Babu G." <phani_babu_99@yahoo.com>, linux1394-devel@lists.sourceforge.net

> I've committed another change (revision 1220) that should fix the
> problems with the Extended ROM.  I checked it with a 2.6 kernel and the
> trunk line.  I don't have access to a 2.4 system at the moment, but it
> should work for that too with the config-rom-2.4 branch.  The trunk line
> changes uses vmalloc as Ben suggested, however, the config-rom-2.4
> version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K.  Note that the
> config-rom-2.4 branch is not an official release branch, but rather a
> development branch that may not always get the latest updates.

Maybe it would be better to have a CSR1212_MALLOC and a
CSR1212_MALLOC_EXT define, and use vmalloc only for the latter. Is that
possible? I think the idea is to limit the use of vmalloc only where
it's needed (really small and frequent use of vmalloc sounds wasteful
and slow).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



