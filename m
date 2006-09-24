Message-ID: <BAY120-F40C5EF641435AA33301E03B0270@phx.gbl>
In-Reply-To: <45069446.5080401@s5r6.in-berlin.de>
From: "Will ." <nodenet@hotmail.com>
Subject: sbp2 scsi abort and reset of non responding devices
Date: Sun, 24 Sep 2006 19:30:36 +0000
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

I finally got enough time to actually make some progress with this and I 
thought I'd let you know the results so far.

I downloaded the sbp2 draft as recomended and implemented the task 
management orb and proceeded to test several reset functions as indicated in 
the spec. Although I believe the status response recieved is as per the sbp2 
draft none of these were able to make the host respond to commands. In the 
end I decided to try a write to RESET_START and call the highlevel host 
reset which does seem to get things going again.

I've modified the abort function as well as the sbp2 draft indicated some 
additional requirements. I've attempted to update the command orb  RQ_FMT to 
3 as recomended in the section about aborting commands. I'm not sure I'm 
calling the PCI functions correctly. I also send a task management orb with 
the function set to ABORT_TASK_REQUEST and the ORB offset set to the 
relevant command orb address. Under my current testing enviornment it 
returns a  status code of 9 (function rejected). I believe that this could 
be because the target does not implement this function, of course there 
could be any number of other reasons (I'm not 100% sure I'm setting the ORB 
offset correctly for starters).

My source is a little messy but I've tried to clean it up a bit and get rid 
of any c++ style comments I may have inadvertantly used :)  and put 
debugging code in the appropriate conditional sections etc. I'm quite happy 
to send a patch or the modified source files if it would be of any use let 
me know.

Regards

W. Wiseman





