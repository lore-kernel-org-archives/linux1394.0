From: Adrian Bunk <bunk@stusta.de>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041220175156.GW21288@stusta.de>
References: <20041220015320.GO21288@stusta.de> <41C694E0.8010609@informatik.uni-bremen.de>
Mime-Version: 1.0
In-Reply-To: <41C694E0.8010609@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 09:53:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, Dec 20, 2004 at 10:01:20AM +0100, Arne Caspari wrote:

> Adrian,

Hi Arne,

> Some of these symbols are used by the open source driver "video-2-1394" 
> ( http://sourceforge.net/projects/video-2-1394 ).
> 
> This driver is supported by The Imaging Source Europe GmbH and used by 
> quite a few of our customers. For most of these customers, it is OK to 
> compile the driver but not to modify the kernel source.
> 
> Please please, do not break the kernel API out of the blue. Supporting a 
> Linux driver is already very frustrating. Currently it is a lot more 
> convenient for our customers to switch to Windows just because the 
> installation and use of the software is much easier there - or at least 
> it is easy enough there to handle the installation where it is not on Linux.
> 
> Breaking the API now will most likely stop The Imaging Source from 
> supporting open source driver development anymore. We just can not 
> effort any unneccessary development anymore. We are already blocked by 
> shortcomings in the LDM and bugs in the Linux driver handling ( see my 
> posings about a hotplugging issue and about the issue that IEEE-1394 
> modules can not be unloaded ).

the perfect solution would be if you'd simply submit your driver for 
inclusion in the main kernel.

After grepping through your CVS sources, it seems hpsb_read and 
hpsb_write are the EXPORT_SYMBOLS affecting you?
So keeping them should address your concerns?

> Thanks and best regards,
> 
> Arne Caspari
> 
> The Imaging Source Europe GmbH

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




