Message-Id: <200212112033.gBBKXBql003167@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 hanging
In-Reply-To: <20021211134801.A22766@nevermore.toe.doomcom.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 12:34:07 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: mathieu@newview.com, gbritton@doomcom.org

On 11 Dec, Gerald Britton wrote:
> On Wed, Dec 11, 2002 at 01:17:46PM -0500, Mathieu Chouquet-Stringer wrote:
>> instead of getting oops, null pointers or invalid instructions
>> (that's what I get with my ipod with vanilla 2.4.20), sbp2 hangs (lsmod
>> reports (initializing) forever and if I unplug/replug the think the machine
>> freezes.
> 
> I reported the same problem on 21 November but didn't get any replies.  The
> sbp2 driver appears to hang in down() when it's waiting on packet state
> changes.
On 21 Nov, Gerald Britton wrote:
> I plugin a OXF911 based ide device and sbp2 loads but fails to initalize.
[http://sourceforge.net/mailarchive/forum.php?thread_id=1333134&forum_id=5389]

Do your SBP-2 devices work with the drivers of 2.4.19? (One way
to get these is to check out the linux1394.org repo, rev 530,
using the svn client.)

Are the problems dependent on module load parameters of ohci1394
or sbp2? (modinfo ohci1394 sbp2)
-- 
Stefan Richter
-=====-=--=- ==-- -=-==
http://arcgraph.de/sr/




