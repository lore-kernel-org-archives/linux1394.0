Message-Id: <200403242059.i2OKxook011432@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: linux1394-Plug & Play
In-Reply-To: <6C45CB2833D9604A935EC3F570D3D9D3F9BA3F@cp-its-exs01.mail.saic.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 13:01:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: BENNY.M.GOTHARD@saic.com
Cc: linux1394-devel@lists.sourceforge.net

On 23 Mar, Gothard, Benny M. wrote:
> We have an application where we want the plug and play when a new device is
> added to 1394 chain to "not renegotiate" priorities and bus until we issue
> a sw command to allow this to occur. The same would be true if an existing
> connection got broken.
> This is because we want the isochronous data to continue until we get to a
> good time in the real-time event [...]

I don't understand you here. There are no *priorities* to
negotiate.

In case of isochronous streaming, one node allocates isochronous
*resources* (channel and bandwith). The resources are lost after
a bus reset but can be re-allocated. Reallocation must happen
within 1000ms after a bus reset, else the respective stream must
be stopped.

Regarding "plug and play":

You can disable *hotplug* handling by the Linux user space simply
by modifiying or removing the ieee1394 agent scripts in
/etc/hotplug, or disable hotplug in the kernel configuration (if
user space hotplug event handling disturbs your application in
any way).

These hotplug scripts essentially load kernel modules or launch
application programs according to device add events but can also
react on device removal.

There is nothing you can do against IEEE 1394 bus reconfiguration
(tree-ID and self-ID procedures) when devices are added or
removed. These are strictly required for the bus to work and are
implemented in hardware anyway.
-- 
Stefan Richter
-=====-=-=-- --== ==---
http://arcgraph.de/sr/




