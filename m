From: Adrian Bunk <bunk@stusta.de>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041221120012.GC5217@stusta.de>
References: <20041220015320.GO21288@stusta.de> <41C694E0.8010609@informatik.uni-bremen.de> <20041220143901.GD457@phunnypharm.org> <1103555716.29968.27.camel@localhost.localdomain> <20041220154638.GE457@phunnypharm.org> <1103573716.31512.10.camel@localhost.localdomain> <41C7DFE9.5070604@informatik.uni-bremen.de>
Mime-Version: 1.0
In-Reply-To: <41C7DFE9.5070604@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 04:02:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Alan Cox <alan@localhost>, Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

On Tue, Dec 21, 2004 at 09:33:45AM +0100, Arne Caspari wrote:
>...
> I would take it like in a library: The API should not change between 
> minor versions - likewise it should be stable in the kernel among all 
> 2.6.x versions. If it changes to version 2.7.x or 2.8.x it would be OK 
> since we could release a driver for a 2.8.x tree then.

The current development model published by Linus Torvalds and
Andrew Morton is that there will be no 2.7.x in the forseeable future, 
but instead the changes that would go into a 2.7 series go into the 2.6 
series...

>  /Arne

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




