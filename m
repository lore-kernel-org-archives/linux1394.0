From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200501050429.j054TWXD011512@auster.physics.adelaide.edu.au>
Subject: Re: PROGRESS...Re: robustness of nodemgr and sbp2 WRT bus resets (fwd)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan  4 20:31:35 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

Hi Stefan / Dave

I noticed your post on the ieee1394-devel mailing list from 3 Jan 2005
reporting on work that Dave Cinege had done on getting reliable ieee1394
operation on units using the Prolific PL3507 chip.  I would be interested in
trying out his patch since I too have an external disk based on the PL3507
which does not work under Linux.  The sourceforge mailing list archive 
doesn't include the attached patch, however.

Would you be able to send me the patch so I can try patching the relevant
bits into my system?  OOI, which kernel version is the patch actually for
(I'm guessing 2.6.x)?  I'm marginally concerned about your comment that
 
> I am not sure whether the Prolific workaround can be integrated as easily.

Why is integration looking difficult?  I guess one possibility is that
the patch is for 2.6.x which won't backport easily to 2.4.x due to changes
in the 2.6.x driver framework.

Best regards
  jonathan



