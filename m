Message-Id: <200304271724.h3RHOho9028604@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030427115603.5575cb8d.billfink@mindspring.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 27 10:26:01 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 27 Apr, Bill Fink wrote:
> On Sat, 26 Apr 2003, Ben Collins wrote:
>> Prior to 906, sbp2 could cause oopses
>> very frequently because it did not interface well with the limited
>> hotplug features of the scsi subsystem in 2.4. [...]

> [...] from my personal experience and following the ieee1394 user and
> devel mailing lists, it doesn't seem that there are any significant
> stability problems with the sbp2 driver.

I saw sbp2 reliability gradually declining after the sync to
kernel 2.4.19. First I and other users head read/write errors
with devices that behaved well before (perhaps due to packet pool
optimizations, it must have been corrected in the meantime). Than
gross problems, or even impossibility, to work with more than one
SBP-2 device as I have seen in a 2.4.21-pre kernel (shipped with
Mandrake 9.1). There were also problems introduced that left a
'ghost' hostadapter behind when the sbp2 driver module was
unloaded, causing oopses with scsi_mod or its /proc interface
(fixed in Rev 906).

Time will show if the recent sbp2 revisions can hold up to the
stability of that in kernel 2.4.19. If it does it would be really
great considering the fact that the node manager seems to be
stable now too. Combined with better userland tools (improved
hotplug helper scripts, on-the-fly mount point creation,
integration into graphical desktop systems) it could become
really comfortable to use FireWire storage devices in Linux based
systems, at last... :)
-- 
Stefan Richter
-=====-=--== -=-- ==-==
http://arcgraph.de/sr/




