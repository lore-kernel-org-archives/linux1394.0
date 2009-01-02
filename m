Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
Date: Fri, 02 Jan 2009 00:22:21 -0800
Message-Id: <1230884541.21144.376.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2009-01-01 at 14:13 +0100, Stefan Richter wrote:
> Do we need variants of the ioctls for iso resource management which
> support libraw1394's raw1394_channel_modify() and
> raw1394_bandwidth_modify()?  These ioctls would perform the necessary
> communication to allocate or deallocate resources but they would not
> enable automatic re- and deallocation.
> 
> The only benefit of such variants would be that a client which uses
> these two libraw1394 calls would not require write permissions to the
> IRM's /def/fw* file.
> 

Yes, I think we should have such capability.  For example, we might want
to allocate or deallocate resources "on behalf" of another device and
automatic re-allocation for the lifetime of our application might not
make sense in that case.

Doesn't FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE do exactly what you are
suggesting?

Also, I presume that FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE should _not_
cause the resource to be automatically freed upon closing of the fd.  Is
that currently the semantics of it?

> However, this would *not* solve the current issue that dvgrab and kino
> require write permission to the local nodes or the IRM's /dev/fw*.  (I
> haven't figured out yet which one it is, since they are typically the
> same, and for what purpose dvgrab and kino need it.  Do they maintain a
> input plug register on the local node?  AFAICT neither dvgrab nor kino
> use raw1394_channel_modify and raw1394_bandwidth_modify, not even
> through libiec61883.)

libraw1394 requires write access to the local node in order to do
enumeration.  See line 164 of fw.c.  It looks for any node in which
node_id == local_node_id to count the total number of ports.  If local
nodes are not writable, it cannot do this test, and comes up with a
total of 0 ports, causing most applications to fail.

That's a pretty severe limitation and it would be nice if it could be
solved.  Is there a better way to get node_id and local_node_id of each
device, perhaps using sysfs?

-David




