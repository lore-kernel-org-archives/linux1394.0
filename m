Date: Thu, 26 Jan 2012 09:47:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire_ohci error
Message-ID: <20120126094752.6cb70c79@stein>
In-Reply-To: <D441417E0DA9A04492DABBEA69346668012940@CUTMBX2.cut.ac.za>
References: <D441417E0DA9A04492DABBEA6934666801290D@CUTMBX2.cut.ac.za>
	<20120125212641.6149bb9d@stein>
	<D441417E0DA9A04492DABBEA69346668012940@CUTMBX2.cut.ac.za>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net
Cc: Pillay Lance <lpillay@cut.ac.za>

For linux1394-devel:

On Jan 26 Pillay Lance wrote:
> Thanks Stefan.. my laptop gives this error most commonly when
> I switch users in Centos6.. right after I log out of one user
> and I am expecting to be presented with the log screen for me
> to select another user to log in as.. the result is a restart
> of the machine.
> 
> I read the link and I think I'm going to disable the firewire..

This sounds pretty bad.  Does anybody have an idea how an X session stop/
start could cause the FireWire controller to send an interrupt (with
regAccessFail event bit and possibly others)?

According to e.g. http://forums.gentoo.org/viewtopic-p-6821838.html, the
graphics controller in Dell M4600 is an AMD Radeon HD6700M.

Sounds to me like there is primarily a graphics driver problem, and the
FireWire issue is a byproduct.  (Sadly, I still haven't found the time yet
to work on proper regAccessFail handling in firewire-ohci...)
-- 
Stefan Richter
-=====-===-- ---= ==-=-
http://arcgraph.de/sr/

