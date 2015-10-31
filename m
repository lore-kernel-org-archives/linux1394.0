Date: Sat, 31 Oct 2015 15:51:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire driver for kernel 3.4
Message-ID: <20151031155112.59b5bb03@kant>
In-Reply-To: <CAMMMAtZOypcLiYeMrc_0k+mO2pS0UOJJtru7qbbxWbX8TVLPMw@mail.gmail.com>
References: <CAMMMAtZOypcLiYeMrc_0k+mO2pS0UOJJtru7qbbxWbX8TVLPMw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vinod Nakka <vbnakka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 30 Vinod Nakka wrote:
> I see there are lots of changes with respect to kernel 2.4, which I am
> relatively familiar with. However when I am trying to port to new kernel
> 3.4, I face some confusion.
> 
> - How can I register my task specific driver, which need s a block of minor
> numbers ?
> 
> - how user space open, close etc calls gets re-directed to my task specific
> driver ?
> 
> Any pointers are really appreciated.

First of all, a lot has happened to the kernel's general APIs for device
drivers (the device model, the driver model) from 2.4 to 2.5/2.6.
Driver programming for 2.6 is IMO very well described in the book "Linux
Device Drivers", 3rd edition, which you can by and can read online for
free at http://lwn.net/Kernel/LDD3/.

Of course the APIs in later 2.6, 3.x, and 4.x kernels kept evolving, and
hence LDD3 has become outdated in parts.  Apparently a 4th edition is
planned but not going to be finished anytime soon.  I am personally not
aware of another current book of similar scope.  You should still got
through LDD3 because some of its chapters might be relevant to your plans.

Aside from that, you should of course look through the source of existing
mainline kernel drivers and find out which ones use mechanisms that you
are needing too.  Furthermore, maybe you can get something out of the
http://kernelnewbies.org/ wiki, forum, mailinglist, or IRC channel.

Second, the ieee1394 kernel subsystem was changed quite a bit during the
transition from 2.4 to 2.5/2.6.  But what's more, an entirely new
alternative subsystem called firewire (its author's project name was juju)
was added in kernel 2.6.22 and continually extended since then.  The
ieee1394 subsystem was finally removed from the mainline kernel after
2.6.36 = before 2.6.37.

To summarize, not only have the general kernel APIs changed dramatically
since 2.4, but here is also a new and different IEEE 1394 kernel-internal
subsystem API.

However, since your work apparently also involves a userspace component,
you can also consider to move the entire driver out to userspace.  IEEE
1394 drivers in userspace have often been using libraw1394 in the past.
This library is still available, but it is not recommended for new
developments because it inherits some baggage from the old ieee1394 kernel
subsystem's interface to userspace and thereby is not an ideal match to
the current firewire kernel subsystem's interface to userspace.

The latter interface (the so-called firewire-cdev interface) involves
character device files which are accessed by ioctl(), read(), and mmap().
There is a short general description of the interface in the kernel source
at Documentation/ABI/stable/firewire-cdev
(http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/tree/Documentation/ABI/stable/firewire-cdev)
and reference documentation in /usr/include/linux/firewire-cdev.h
(http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/tree/include/uapi/linux/firewire-cdev.h).

The firewire-cdev interface exposes almost the same IEEE 1394 I/O
functionality to userspace as the firewire-core driver exposes
kernel-internally to kernelspace drivers.  This means that there is
virtually no need at all to write an IEEE 1394 I/O driver in kernelspace,
as it can be written much more conveniently in userspace, if we consider
purely the IEEE 1394 related side of such drivers.

And indeed, IIDC video drivers and DV/HDV video drivers have traditionally
been implemented in userspace and are still living in userspace --- in the
form of libdc1394 in case of IIDC and for example dvgrab in case of DV/HDV.

Nevertheless, quite a few IEEE 1394 drivers are implemented as kernelspace
drivers, often simply for the reason of offering a standardized interface
to userland.  There are
  - firewire-sbp2 which exposes SBP-2/-3 devices as normal SCSI devices to
    upper kernel layers and userland,
  - sbp-target which enables Linux hosts to act as SBP-2 target device in
    the same fashion as SCSI targets on Linux are set up for other
    interconnects (this is in contrast to firewire-sbp2 which lets Linux
    act as SCSI initiator over IEEE 1394),
  - firewire-net which enables IPv4/v6 over IEEE 1394 as normal networking
    interface,
  - staging/fwserial which implements a serial console over IEEE 1394, and
    this console can be used the same way as other console drivers,
  - firedtv which enables access to certain EOL DVB tuners via the
    standard Linux DVB ABI, so that userland can access them in the very
    same way like PCI attached or USB attached DVB tuners,
  - several audio I/O drivers in sound/firewire/ which expose IEEE 1394
    audio devices to userland as normal ALSA devices.

Speaking of standardized interfaces to userspace:  There have been
attempts in the past to implement access to IIDC and DV devices via the
standard V4L (video4linux) interface by means of loopback drivers in
userspace or LD_PRELOAD based drivers in userspace.  These attempts were
not particularly sustainable, among else because loopback drivers never
had mainline kernel support.
-- 
Stefan Richter
-=====-===== =-=- =====
http://arcgraph.de/sr/



