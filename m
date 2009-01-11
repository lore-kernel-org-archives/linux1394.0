Subject: Re: [PATCH libraw1394] Work without permission to access local
	node's /dev/fw*
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4969E750.7000309@s5r6.in-berlin.de>
References: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>
	<1231613667.3538.23.camel@localhost.localdomain>
	<tkrat.4b5423d17b3e1dec@s5r6.in-berlin.de>
	<tkrat.a1f47537700687a6@s5r6.in-berlin.de>
	<tkrat.df49ccaa49248bc9@s5r6.in-berlin.de>
	<1231631063.3538.31.camel@localhost.localdomain>
	<4969E750.7000309@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 12:01:21 -0800
Message-Id: <1231704081.3538.74.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Sun, 2009-01-11 at 13:34 +0100, Stefan Richter wrote:
> David Moore wrote:
> > For what it's worth, Fedora seems to be doing this with hal and
> 
> Isn't it plain udev rather than hal?
> 

I think that was true with older version of Fedora, but F10 seems to be
purely hal now (although some non-firewire stuff is still pure udev).
Here's a snippet
from /usr/share/hal/fdi/policy/10osvendor/20-acl-management.fdi on F10:

...
    <!-- Firewire devices are mostly driven by userspace libraries -->
    <match key="info.capabilities" contains="ieee1394_unit.iidc">
      <append key="info.capabilities" type="strlist">access_control</append>
      <merge key="access_control.file" type="copy_property">@ieee1394_unit.origi
nating_device:ieee1394.device</merge>
      <merge key="access_control.type" type="string">ieee1394-iidc</merge>
    </match>
    <match key="info.capabilities" contains="ieee1394_unit.avc">
      <append key="info.capabilities" type="strlist">access_control</append>
      <merge key="access_control.file" type="copy_property">@ieee1394_unit.origi
nating_device:ieee1394.device</merge>
      <merge key="access_control.type" type="string">ieee1394-avc</merge>
    </match>
...

I must say, the ACL approach is pretty nice -- the only annoying part is
all the levels of indirection with udev, hal, and PolicyKit that make it
hard to figure out what's going on.

> Also, the Fedora rules don't grant access to the local node to
> unprivileged users, which is good and, for now, bad:
> https://bugzilla.redhat.com/show_bug.cgi?id=441073
> Should I be surprised that it takes users and distro maintainers and
> upstream developers so long (exists since Fedora 7) to identify and fix
> this issue?
> 

Yes, irritating indeed -- but not surprising considering that before
your libraw1394 patch, there was no incentive for /dev/fw* to not all be
writable.  I'm hoping things will start to clear up now.

-David




