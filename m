Message-ID: <3EBFF041.7070701@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: cycle times don't match
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 12 12:05:15 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I have the following configuration. 3 nodes make up a 1394 bus. Linux is 
the root master one. Each node has just one card. Date flows from one 
node to the linux box, the Linux box reads the data decides things, and 
then writes data to the other node. I thought the cycle count coming 
into those callbacks was somewhat "global". But my profiling shows that 
they don't seem to be. To test, I simply built a circular array which 
both callbacks would write timestamps, the cycle count, and of course 
whether it was the read or write callback. Looking at the captured 
feedback, I can see a run of ever increasing cycle times for the one 
type of callback, and then a run of the other will occur. But its cycle 
times will be nowhere near the other (in fact they seem to consistently 
be ~4000 off). When the other run resumes, it will pick up where it was 
before the other run started. If these cycle counters aren't coincident, 
how does one coordinate data flows?

I'm being rather stringent with my init and start commands. I'm using 
4000 packets for both the (multi)read and write. I'm telling both to use 
an irq frequency of 1 (I know, thrash the kernel; this value appears to 
only be a hint though? because I'm seeing "bursts" of about size 10 
still). I prebuffer no packets for the writing. I tell both APIs to 
start on cycle 0. The read/write callbacks run in separate threads, but 
in the same program.

I'm also using a somewhat dated version (~102 I think of rawiso) for 
2.4.19. Maybe this is a known bug that I didn't see go by in the list 
and fixed in more recent versions? I'm loathe to upgrade on a whim 
though, I've been burned by that one before.

TIA

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




