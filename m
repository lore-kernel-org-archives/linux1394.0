Message-ID: <42F267F7.9020106@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 and gap count
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  4 12:11:29 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list,

a few days ago I noticed another phenomenon about the elusive "aborting
sbp2 command" glitch. I moved a large amount of small to medium sized
files to a FireWire disk and these messages began to appear repeatedly.
(The SBP-2 devices in my possession nearly never show "aborting sbp2
command"s.) I don't know why but I lowered the gap count from 63 to 5
and the messages stopped immediately. It stopped too promptly to be mere
coincidence.

(A few more details: I used 1394commander for that, which caused raw1394
to autoload when I ran it. But I don't think the mere module loading was
the decisive point. Furthermore I only sent the phy packet but did not
reset the bus.)

I can't offer an interpretation yet but I thought I should mention it
here anyway.
-- 
Stefan Richter
-=====-=-=-= =--- --=--
http://arcgraph.de/sr/



