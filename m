From: Andrew Morton <akpm@osdl.org>
Subject: Re: New Oops at boot with 2.6.3-mm1
Message-Id: <20040219110044.11ecf640.akpm@osdl.org>
In-Reply-To: <20040219124728.GE456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com>
	<20040218145449.513a54b2.akpm@osdl.org>
	<20040218230848.GB456@phunnypharm.org>
	<1077150546.2577.16.camel@mischief.mahonia.com>
	<20040219003158.GC456@phunnypharm.org>
	<1077170365.2474.15.camel@mischief.mahonia.com>
	<20040219124728.GE456@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 11:07:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: mark@mahonia.com, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> wrote:
>
> Problem is I have no idea how to cleanly push down to
>  the VFS that a disk was removed while it was mounted so that it can be
>  handled somewhat gracefully.

Al Viro recently added infrastructure to support this (the file->f_mapping
stuff) but I'm not sure that everything has been fully wired up yet.




