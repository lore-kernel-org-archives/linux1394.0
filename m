Message-ID: <3DF22522.1040802@pop.agri.ch>
From: Andreas Tobler <toa@pop.agri.ch>
MIME-Version: 1.0
Subject: Re: sbp2 problems/IO errors
References: <200212060023.gB60NTYW016003@hirsch.in-berlin.de>
In-Reply-To: <200212060023.gB60NTYW016003@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  7 08:44:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, shawn@cpl.net, wcoekaer@wimmekes.net

Stefan Richter wrote:

> 
> AFAIU, there went some optimizations into sbp2 between 2.4.19 and
> 2.4.20. They seem to have broken compatibility with numerous
> SBP-2 devices that behaved very well before. These issues of sbp2
> I refer to are typically cured by
> # modprobe sbp2 sbp2_serialize_io=1

Hey, thanks! Since friday morning the drive is still alive.
Changed the whole ieee1394 to be modules not only sbp2. And now I (and 
the drive) feel a bit better.

> 
> I can't say anything to the problem you noticed with 2.4.19. The
> message is not that specific. Try the various spb2 parameters
> here, too. You may also turn "excessive debug output" on for
> ohci1394 and ieee1394 (warning: high load on log volume) and/or
> #define CONFIG_IEEE1394_SBP2_DEBUG 2 in sbp2.c for further
> research. (You want to do that on a spare machine instead of the
> newsserver.)
Am I right, that excessive dbg is only usable for testing and not for 
live machines?  (dumping /var/log/messages full on heavy disk I/O?)

Thanks for help!
Andreas




