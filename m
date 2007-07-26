Message-ID: <46A8FC65.5070101@s5r6.in-berlin.de>
Date: Thu, 26 Jul 2007 21:56:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bug#432614: dvgrab doesn't work on Debian since Linux 2.6.22
References: <200707252320.36169.schanzi_@gmx.de>
	<200707262010.28973.schanzi_@gmx.de>
	<200707261144.17272.dan@dennedy.org>
	<200707262108.09840.schanzi_@gmx.de>
In-Reply-To: <200707262108.09840.schanzi_@gmx.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Schanze <eriks@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>, linux1394-user@lists.sourceforge.net, 432614-forwarded@bugs.debian.org

Erik Schanze wrote:
> Dan Dennedy <dan@dennedy.org>:
>> The deprecated raw1394 isochronous API and the new stack are 2
>> different things. However, the new stack naturally does not implement
>> the deprecated API.
>>
> Ah. I understood.
> The deprecated isochronous API is not needed for dvgrab in Debian, 
> because I packed version 2.1 last week.

Excellent.

> But dvgrab needs a /dev/raw1394 device, that the kernel 2.6.23 will
> only provide via new firewire stack and (unreleased) new libraw1394, 
> right?

The situation with 2.6.22 and very probably with 2.6.23 too is that a
production kernel should have the old ieee1394 drivers enabled and the
new firewire drivers disabled.

Advanced users may of course choose to also, or only, enable the new
drivers and help test them.  Their support will be most welcome.  Of
course the Fedora kernel team already has the new stack enabled and the
old one switched off in Fedora 7, but they also already moved their
userland to the new stack during the Fedora 7 preparation phase.  So the
situation on Fedora is a bit different from what I said above about
production kernels.

/If/ you enable the new stack, then the firewire-core driver with
firewire-ohci underneath will let udev create character device files
which are per default named /dev/fw0 and so on.  Different to raw1394,
there is one file created for each FireWire device, including the local
card.

Kristian's extension to libraw1394 automatically uses the proper
/dev/fw* file.  You can even give different file permissions to the
/dev/fw* files based on device type information to be looked up in
sysfs.  I.e. default to no access for unprivileged users but grant
unprivileged access to AV/C and IIDC devices.  Kristian's libraw1394
extension, if run by an unprivileged user, should get hold of the device
with the liberal permissions.  (There are per-bus functions that can be
sent through all device files, and there are per-device functions that
can only be sent through the file that belongs to the device.)

There are still some problems though:

  - Kristian's extension is not available in an official libraw1394
    release, only in his own repo.

  - AFAIK his extension is currently hardwired as a compile-time
    option.  Either you compile libraw1394 for the old drivers, or you
    compile for the new ones.  Best would be if libraw1394 transparently
    supports both in the same build.

  - As mentioned, OHCI-1394 1.0 controllers are currently unsupported
    by the isochronous part of the new drivers, and there inevitably
    are other bugs waiting to be found, debugged, fixed.

>>> Could you please stand up for delaying the removal?
>> If I did not mention it on the linux1394 mailing list (I thought I
>> did)... in light of the new firewire stack, maybe we should not
>> actually remove any deprecated items in the ieee1394 stack and just
>> let them go away when ieee1394 is completely removed.
>>
> If I understand it right, the deprecated items could be removed for
> dvgrab 2.1, but old firewire stack should be enabled until the new
> libraw1394 for it was released.
> Is this correct?

Yes, indeed.
-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/



