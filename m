Message-ID: <42127EC2.3000300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Why are firewire writes significantly slower?
References: <4E1B8105-7F8B-11D9-B20C-000393467F1A@arlut.utexas.edu>
In-Reply-To: <4E1B8105-7F8B-11D9-B20C-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 15:10:58 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ken Offer wrote:
> I did try.  I got the 1394commander to compile, but unfortunately it 
> wouldn't link against libraw properly.  I think it wanted the "so.8" 
> version of libraw, and there was only a "so.5" version.

It needs libraw1394 v0.10.0 or later. Many distributions still have
v0.9. You can build and install a newer libraw1394 in parallel to an
older one, just make sure that the search paths during compilation,
linking, and runtime of 1394commander are correct...

Alas I do not know of any other way to check the bus arbitration mode.
Well, maybe I could give you a simple kernel hack that accomplishes the
same if you find it easier to build new 1394 drivers than to build
1394commander. But I will be on the road during the next few days.

(Explanation: OS X probably optimizes arbitration gaps, Linux does not
yet. But a pure 1394b bus should automatically use Beta arbitration mode
--- or BOSS arbitration or however it is called --- which does not use
the 1394(a) arbitration gaps. IOW 1394b Beta arbitration performs the
same under OS X and Linux, while 1394(a) arbitration perfoms better
under OS X than under Linux but always worse than 1394b Beta
arbitration. This is only an issue for asynchronous transactions as used
by sbp2 and eth1394, not for isochronous streams as used for audio/video.)

And in the other post:
> I have no idea how close or far the cylinders were during these tests.  
> I assume both the HFS+ and XFS file systems would put blocks of the 
> same file close together.

Sorry, I was unclear in my replies. What I meant was that OS X and Linux
should be tested on the same partition. The throughput of harddisk
drives systematically depends on the accessed region of the platters,
therefore the two OSs should use the same regions. (Less ideal
alternative: Different but closely adjacent regions of small size, i.e.
only a fraction of the total size of the disk, to keep the then
inevitable systematic error of measurement small.)

> Think simple.

Yes, I really should do that more often.  ;-)

BTW, a nice storage benchmarking utility is bonnie++:
http://www.coker.com.au/bonnie++/
I do not know though whether it compiles out-of-the-box on OS X. Linux
distributions should have it as precompiled package.
-- 
Stefan Richter
-=====-=-=-= --=- -====
http://arcgraph.de/sr/



