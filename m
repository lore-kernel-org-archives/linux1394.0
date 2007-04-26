Message-ID: <463071BE.1020408@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 11:32:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: regression in repeater support
References: <20070424140906.GA23134@ingate.macqel.be>
	<20070425084130.GA18188@ingate.macqel.be>
In-Reply-To: <20070425084130.GA18188@ingate.macqel.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Philippe De Muyter wrote:
> I must add that I now also tested with an old 2.4 kernel, and coriander
> works with that.  So this is really a regression, hence the new subject.
> 
> Any suggestion ?
> 
> Philippe
> 
> I wrote:
>> Hi all,
>> 
>> I try to use a `Glass Optical Fiber Repeater 800' from Unibrain between
>> my ptgrey camera and my linux computer.  Without the repeater, everything
>> works fine, but with it the programs don't ever start !

Are there substantial differences in log messages from the1394 drivers
in dmesg without vs. with repeater (but both times with the same kernel)?

>> I try e.g. coriander, or dc1394_reset_bus, but they both get blocked, and
>> are not killable.  They die however if I unplug the firewire cable from the
>> computer port.
>> 
>> When they are blocked, `ps' shows `raw1394_read' as WCHAN.

Hmm.  The waiting function in raw1394_read is an interruptible one.
Strange that the program cannot be killed.

>> This is with the latest (svn/cvs) versions of the ieee1394 drivers,
>> libraw1394, libdc1394 and coriander.

There is no latest svn version of the ieee1394 drivers.  What kernel do
you use, and where did you get the drivers from?

Dan, could you rewrite http://www.linux1394.org/svn.php ?
svn.linux1394.org contains only a historic archive of the sources.
Therefore this page should only provide pointers to the git repo, to the
libraw1394 repo, and perhaps the commandline to checkout libraw1394.

>> The hardware works, as a colleague of mine has shown with ptgrey's flycap
>> running on ms-windows :(
>> 
>> Any suggestion ?
>> 
>> Philippe

>>>From Linux 2.6.19 onwards, raw1394_read waits on a kernel object called
wait queue.  In Linux 2.6.18 and before and in Linux 2.4, it waits on a
kernel semaphore.  What if you try Linux 2.6.18?
-- 
Stefan Richter
-=====-=-=== -=-- ==-=-
http://arcgraph.de/sr/



