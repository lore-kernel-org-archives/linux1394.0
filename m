From: Jork <jork-linux1394-devel@os.inf.tu-dresden.de>
Subject: Re: OHCI 1394 module usage count
In-Reply-To: <20030910112859.GC946@phunnypharm.org>
Message-ID: <Pine.A41.4.56.0309101433480.41614@os.inf.tu-dresden.de>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de>
 <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
 <20030910112859.GC946@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 05:38:13 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben,

> You can also unplug the disk from the ieee1394 bus, having the same
> affect.

I am not familar with the internal architecture of the 1394 stack, so I
don't know how device disconnects are handled from the respect of the host
controller driver. What I expect to get at the user level are I/O errors
and the possibility to unmount the device.

> How does it crash the machine? It shouldn't.

Agree. But unplugging the device and freeing some kernel module while
references to it exist in the kernel are two different things.

Jork



