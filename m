From: Jody McIntyre <scjody@modernduck.com>
Subject: Proposed debugging changes
Message-ID: <20050405203445.GX1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 13:35:50 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I would like to change the way debugging is implemented in ieee1394, to
allow runtime control and more fine-grained control of what is printed.
Here's what I propose:

Debugging support
-----------------
ieee1394 debugging is controlled by two Kconfig variables:
IEEE1394_VERBOSEDEBUG and IEEE1394_DEBUGMASK.  Setting IEEE1394_DEBUGMASK
adds code to manage debug messages and enables the debugmask variable:
/sys/bus/ieee1394/debugmask .  The initial value of the debug mask is
set by IEEE1394_DEBUGMASK.  0 means "no debugging" and ffffffff enables all
possible debug messages.  For more control, create your own mask by adding
the bits corresponding to the messages you want.

        1 - core: dump every patket 
        2 - nodemgr: verbose debug
        4 - (reserved)
        8 - (reserved)
       10 - ohci1394: initialization/unload
       20 - ohci1394: async send/receive
       40 - ohci1394: iso send/receive
       80 - ohci1394: verbose interrupt handling
      100 - (reserved)
      200 - (reserved)
      400 - pcilynx: initialization/unload
      800 - pcilynx: async send/receive
     1000 - pcilynx: iso send/receive
     2000 - pcilynx: verbose interrupt handling
     4000 - (reserved)
     8000 - (reserved)
    10000 - dv1394: some debugging messages, but none during DMA frame xmit
    20000 - dv1394: lots of messages, including during DMA frame xmit
    40000 - (reserved)
    80000 - video1394: verbose debugging
   100000 - sbp2: debug orbs
   200000 - sbp2: debug DMA
   400000 - sbp2: verbose debug
   800000 - sbp2: verbose debug; all debug messages as KERN_ERR
  1000000 - sbp2: packet dump
  2000000 - (reserved)
  4000000 - raw1394: verbose debug
  8000000 - (reserved)
 10000000 - (reserved)
 20000000 - (reserved)
 40000000 - (reserved)
 80000000 - (reserved)


I'll probably implement this in the next few days unless anyone has any
better suggestions.

Jody



