From: Ben Collins <bcollins@debian.org>
Subject: Re: Proposed debugging changes
Message-ID: <20050406043314.GA9422@phunnypharm.org>
References: <20050405203445.GX1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050405203445.GX1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 21:32:07 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

I like it. Always wanted a way to control which parts of the debug came
out, which usually meant hand hacking.

+1 from me

On Tue, Apr 05, 2005 at 04:34:45PM -0400, Jody McIntyre wrote:
> I would like to change the way debugging is implemented in ieee1394, to
> allow runtime control and more fine-grained control of what is printed.
> Here's what I propose:
> 
> Debugging support
> -----------------
> ieee1394 debugging is controlled by two Kconfig variables:
> IEEE1394_VERBOSEDEBUG and IEEE1394_DEBUGMASK.  Setting IEEE1394_DEBUGMASK
> adds code to manage debug messages and enables the debugmask variable:
> /sys/bus/ieee1394/debugmask .  The initial value of the debug mask is
> set by IEEE1394_DEBUGMASK.  0 means "no debugging" and ffffffff enables all
> possible debug messages.  For more control, create your own mask by adding
> the bits corresponding to the messages you want.
> 
>         1 - core: dump every patket 
>         2 - nodemgr: verbose debug
>         4 - (reserved)
>         8 - (reserved)
>        10 - ohci1394: initialization/unload
>        20 - ohci1394: async send/receive
>        40 - ohci1394: iso send/receive
>        80 - ohci1394: verbose interrupt handling
>       100 - (reserved)
>       200 - (reserved)
>       400 - pcilynx: initialization/unload
>       800 - pcilynx: async send/receive
>      1000 - pcilynx: iso send/receive
>      2000 - pcilynx: verbose interrupt handling
>      4000 - (reserved)
>      8000 - (reserved)
>     10000 - dv1394: some debugging messages, but none during DMA frame xmit
>     20000 - dv1394: lots of messages, including during DMA frame xmit
>     40000 - (reserved)
>     80000 - video1394: verbose debugging
>    100000 - sbp2: debug orbs
>    200000 - sbp2: debug DMA
>    400000 - sbp2: verbose debug
>    800000 - sbp2: verbose debug; all debug messages as KERN_ERR
>   1000000 - sbp2: packet dump
>   2000000 - (reserved)
>   4000000 - raw1394: verbose debug
>   8000000 - (reserved)
>  10000000 - (reserved)
>  20000000 - (reserved)
>  40000000 - (reserved)
>  80000000 - (reserved)
> 
> 
> I'll probably implement this in the next few days unless anyone has any
> better suggestions.
> 
> Jody
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



