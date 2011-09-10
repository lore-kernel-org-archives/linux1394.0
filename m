Date: Sat, 10 Sep 2011 10:52:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci register access failure [Fujitsu Lifebook T901]
Message-ID: <20110910105242.0b8de05f@stein>
In-Reply-To: <CAKYaK8ujBqt4gbeLfrbv=NQp8fSgXYekEtOpe+4wxK8hjmgB8A@mail.gmail.com>
References: <CAKYaK8vFJNgGqO5T9TBsO+bzZ_KKhe=My0GNB3Cm+KbSPAXajA@mail.gmail.com>
	<4E63153A.5060805@gatzka.org>
	<CAKYaK8sHUmqMUYSfh3abaYXgPnEhzTqU8Fbh0LUbHyj7jtC5Gw@mail.gmail.com>
	<4E63A3F8.1080904@gatzka.org> <20110904184735.26941b08@stein>
	<CAKYaK8ujBqt4gbeLfrbv=NQp8fSgXYekEtOpe+4wxK8hjmgB8A@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nikita Kitaev <nikitakit@gmail.com>
Cc: ming.lei@canonical.com, linux1394-devel@lists.sourceforge.net

On Sep 04 Nikita Kitaev wrote:
> On Sun, Sep 4, 2011 at 9:47 AM, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > On Sep 04 Stephan Gatzka wrote:
> >>
> >> > 0c:00.0 FireWire (IEEE 1394): O2 Micro, Inc. Device 11f7 (rev 05)
> >>
> >> Never heard of this device. Quick googleing didn't gave me a datasheet.
> >> Without a datasheet that's hard to solve.
> >
> > This happens to be the same device as in
> > https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719 .
> > That bug was also gathered from Ubuntu 11.04 but from Dell laptops.
> >
> > A fix for this bug has been posted and waits to be sent upstream:
> > http://user.in-berlin.de/~s5r6/linux1394/pending/1324-firewire-ohci-add-no-msi-quirk-for-o2micro-controller.patch
> >
> > Nikita, if you run "modprobe -r firewire-ohci" and then "modprobe
> > firewire-ohci quirks=0x10", are there still register access failures
> > logged after that second modprobe?
> >
> I haven't been seeing any more of them. Thank you for the fix.

Either switching off MSI (with the quirks=0x10 bit) or the unloading and
reloading of the driver may have fixed it.  A good way to find out would be
to configure firewire-ohci to use the quirks flag already when it is
loaded for the very first time during system start-up.  But I don't know
how to do this on Ubuntu 11.04.  Could anybody else on the list tell which
steps need to be taken?

I suppose the modprobe configuration needs to be propagated into an
initrd, which I haven't been using myself for a long time now.  If
firewire-ohci is _not_ already loaded from an initrd though but only later
from the regular root filesystem, the following should do it:
$ echo "options firewire-ohci quirks=0x10" > my_own_firewire.conf
$ sudo mv my_own_firewire.conf /etc/modprobe.d/
$ sudo chown root:root /etc/modprobe.d/my_own_firewire.conf
This requires that the file /etc/modprobe.conf does not exist, which is
probably true on the current versions of a majority of distributions now.
-- 
Stefan Richter
-=====-==-== =--= -=-=-
http://arcgraph.de/sr/



