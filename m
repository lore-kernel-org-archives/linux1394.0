From: Sam Ravnborg <sam@ravnborg.org>
Subject: Re: [patch] fix vlsi_ir.c compile if !CONFIG_PROC_FS
Message-ID: <20030607170926.GB20413@mars.ravnborg.org>
References: <20030607152434.GQ15311@fs.tum.de> <Pine.SOL.4.30.0306071815120.6449-100000@mion.elka.pw.edu.pl> <20030607165951.GA13377@fs.tum.de>
Mime-Version: 1.0
In-Reply-To: <20030607165951.GA13377@fs.tum.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  7 10:10:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: Bartlomiej Zolnierkiewicz <B.Zolnierkiewicz@elka.pw.edu.pl>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net, Jean Tourrilhes <jt@bougret.hpl.hp.com>, linux-net@vger.kernel.org, linux-kernel@vger.kernel.org, trivial@rustcorp.com.au

On Sat, Jun 07, 2003 at 06:59:51PM +0200, Adrian Bunk wrote:
> > 
> > I've seen Sam's mail but this is generic solution to quiet compiler
> > and will work for any remove_proc_entry() user.
> 
> Yup, for this specific error Sam's solution is the best one, but your 
> patch e.g. solves the ieee1394_core.c compile error I reported, too.

Actually both should be applied.
The ifdef/endif pair is redundant when Bartlomiej's patch is applied.

	Sam



