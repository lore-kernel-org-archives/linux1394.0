From: Bill Fink <billfink@mindspring.com>
Subject: Re: Proposed debugging changes
Message-Id: <20050406005728.07bc6c7f.billfink@mindspring.com>
In-Reply-To: <20050405203445.GX1111@conscoop.ottawa.on.ca>
References: <20050405203445.GX1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 21:58:10 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 5 Apr 2005, Jody McIntyre wrote:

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
> I'll probably implement this in the next few days unless anyone has any
> better suggestions.

I was going to ask about eth1394 but in checking its source code it
seems it doesn't have any debug prints.

If you go with the above, how about merging the ohci1394 and pcilynx
cases to save some bits for other future use.

Actually I think it would be better to have separate debug control for
each driver rather than a messy bitmask, something along the lines of:

	/sys/bus/pci/drivers/ohci1394/debug
	/sys/bus/pci/drivers/pcilynx/debug
	/sys/bus/ieee1394/debug				[for core/nodemgr]
	/sys/bus/ieee1394/drivers/raw1394/debug
	/sys/bus/ieee1394/drivers/video1394/debug
	/sys/bus/ieee1394/drivers/dv1394/debug
	/sys/bus/ieee1394/drivers/sbp2/debug

I think that might be easier to use.  The individual debug settings
could have values differentiating the breakdowns you gave above.

In any event what you are proposing is a major improvement over the
current situation.

						-Bill



