From: Andi Kleen <ak@suse.de>
Subject: Re: x86_64-mm-ieee1394-early.patch  (was Re: 2.6.17-mm3)
Date: Wed, 28 Jun 2006 10:54:16 +0200
References: <20060627015211.ce480da6.akpm@osdl.org>
	<44A112F8.50104@s5r6.in-berlin.de>
	<6019a8e7463a2cd6ee436e03071c65bd@bga.com>
In-Reply-To: <6019a8e7463a2cd6ee436e03071c65bd@bga.com>
MIME-Version: 1.0
Message-Id: <200606281054.16906.ak@suse.de>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Milton Miller <miltonm@bga.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>


> >
> > Perhaps it doesn't matter, but shouldn't it rather be a
> > subsys_initcall(ieee1394_init)?

It can't be too early because then it might be before PCI and other
stuff it uses. fs_* is still before most other drivers.

> 
> and the #ifdef MODULE is not necessary, init.h detects building for
> a module and coverts all *_initcall to module_init.

Fair point.

-Andi



