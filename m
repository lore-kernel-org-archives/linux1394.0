Message-Id: <200302161700.h1GH0ChR029322@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: linux1394.org website updates
In-Reply-To: <1044067821.1659.194.camel@kino.dennedy.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 16 09:01:06 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

On 31 Jan, Dan Dennedy wrote:
>> : sbp2_max_sectors
>> :     Change max sectors per I/O supported (default = 255)
>>       The default value is safe for older SBP-2 bridges. Can be
>>       raised with most bridges for a little performance gain.
>> 
>> (At least I think so; is there actually a performance penalty
>> with the default value?)
> 
> I have been quite satisfied with the performance of my 1394 drive using
> the default. I can stream 2 separate DV clips off the drive
> simultaneously to drive dv1394d running on another card.

I performed some tests now, tar'ing and cp'ing between a 5400 rpm
hdd at an OxSemi 911 bridge, a cd-rom at an LSI bridge, and an
IDE 5400 rpm hdd on an idle 1.6 GHz Athlon PC. I used Mandrake's
2.4.19 kernel for this, i.e. ohci1394 and sbp2 of revision 530.
Mid-sized to big-sized files were to read and to write.

I ran each operation 3 times with the default parameters of sbp2
(512 sectors per I/O), 3 times with sbp2_max_sectors=16384 and 1
to 3 times with 262144. (3 measurements of the same operation are
still almost insufficient to eliminate random variations in those
performance measurements.)

The second series showed a few percent less CPU utilisation than
the first (from less than 1% up to 5% saving in CPU time), while
the third run revealed no advantage at all.

I guess, tuning this parameter may possibly be of marginal
interest to those who have e.g. multiple busy 1394 disks hooked
to a single host computer, or those who want to squeeze the very
last performance reserve out of their machine for a CPU intensive
task that runs in parallel to 1394 I/O. Everybody else can leave
the max_sectors module load parameter alone without a thought.
-- 
Stefan Richter
-=====-=--== --=- =----
http://arcgraph.de/sr/




