Subject: MPEG2-TS now in libiec61883
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1087174089.30348.24.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 17:50:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

libiec61883 continues to progress. I just committed MPEG2-TS reception
and transmission and improved upon the point-to-point connection
management procedure (my device requires it to capture). I invite 
(H)DTV, MicroMV, and HDV experimenters to try it out.

At this point, we still need someone to contribute amdtp reception
(should be easy, right?), and I need to make improvements in the plug
control register hosting and connection management procedures. We might
also want to make some interface changes to hide structs and expose
performance parameters: number of buffers, irq interval, and
pre-buffering.

+-DRD-+





