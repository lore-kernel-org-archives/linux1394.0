Message-ID: <4969E750.7000309@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 13:34:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Work without permission to access local node's
	/dev/fw*
References: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>	
	<1231613667.3538.23.camel@localhost.localdomain>	
	<tkrat.4b5423d17b3e1dec@s5r6.in-berlin.de>	
	<tkrat.a1f47537700687a6@s5r6.in-berlin.de>	
	<tkrat.df49ccaa49248bc9@s5r6.in-berlin.de>
	<1231631063.3538.31.camel@localhost.localdomain>
In-Reply-To: <1231631063.3538.31.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

David Moore wrote:
> For what it's worth, Fedora seems to be doing this with hal and

Isn't it plain udev rather than hal?

> PolicyKit these days.  Luckily, Fedora 10 already ships by default with
> a configuration that makes AV/C and IIDC devices writable.

Also, the Fedora rules don't grant access to the local node to
unprivileged users, which is good and, for now, bad:
https://bugzilla.redhat.com/show_bug.cgi?id=441073
Should I be surprised that it takes users and distro maintainers and
upstream developers so long (exists since Fedora 7) to identify and fix
this issue?

> I'm not sure what the other distros are doing.

Debian enabled CONFIG_FIREWIRE only temporary in unstable or/and
testing, then reverted to ieee1394.  So it's likely that they don't have
firewire udev rules yet (in contrast to ieee1394 related rules), but I
haven't checked.

Then there was one other distro which enabled CONFIG_FIREWIRE only by
accident.

On Gentoo, kernel configuration is basically the admin's choice rather
than the distributor's.  Gentoo already provide means to configure
libdc1394 and a libraw1394 v1 derivate for firewire at build-time.  But
they don't have firewire udev rules, just the ieee1394 related rules.

Ubuntu has an RFE to migrate to firewire; they started to provide
parallel installation of old and new drivers:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/276463

Overall, it's likely that no other distribution besides Fedora (and Red
Hat Enterprise Linux?) has firewire udev rules at this point.

My idea is to introduce such rules to distros mainly indirectly via
upstream udev.  One possible hurdle on this way is that some distros use
classic Unix group ownership to control access to device files like
video1394's ones while others use ACLs, notably Fedora.  But this is
something to be discussed at the linux-hotplug list where hopefully
maintainers from a few distros are watching.  But before that I would
like to wait for a libraw1394 release which is actually able to deal
with stricter /dev/fw* permissions.

Hypothetically we could also do it the other way around:  Bring
respective rules into an udev release, then recommend this udev release
in the release notes of a libraw1394 v2.0.x.  (That way, distro
packagers of libraw1394 notice that they should pay attention to their
udev package when they look into a libraw1394 package update.)  But I
don't really want to suggest some rules to upstream udev which aren't
adequate for the latest libraw1394 release.

Other ways to get these rules into distros are of course distro
bugzillas, but that will be case-by-case work.
-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/



