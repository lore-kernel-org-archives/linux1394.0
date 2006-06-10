Message-ID: <448B360D.9060101@s5r6.in-berlin.de>
Date: Sat, 10 Jun 2006 23:13:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 driver cannot handle hard disks going into power save mode
References: <20060610192732.GA5853@suse.de>
In-Reply-To: <20060610192732.GA5853@suse.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
> Maxtor OneTouch III seems to be a new toy, google doesnt know about this problem.
> 
> https://bugzilla.novell.com/show_bug.cgi?id=183011
> 
> Description:  
> 
> The sbp2 driver cannot handle hard disks going into power save mode.
[...]

I will try to handle this via Novell's Bugzilla since I will require the 
submitter's assistance.

Note, there is no power management specification in SBP-2 or in IEEE 
1394. There is only a "1394 Trade Association Power Specification" which 
I do not have a copy of (yet). I don't know if the Maxtor OneTouch 
adheres to this specification or to some related SCSI spec (waking up 
the disk would then be a task for sd, not for sbp2) or implements an own 
hack.

We had one or two reports of this kind before but I don't remember that 
we came to any conclusion.
-- 
Stefan Richter
-=====-=-==- -==- -=-=-
http://arcgraph.de/sr/



