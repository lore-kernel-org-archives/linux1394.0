From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <Pine.LNX.4.44.0210251559420.1740-100000@jeckle.adv>
Message-ID: <Pine.LNX.4.44.0210251655371.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 08:57:02 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Just a quick note before I'm off for the weekend, I've now managed to get 
full rate DV out (using the simple patch to reduce the IQ rate).  It 
seemed that issuing the command:
  cat /dev/dv > dump.dv
was the source of the problem as it only uses a 1k input buffer.  This 
ment that the read function in the driver was bing called ~140 times per 
frame which our system was unable to cope with.
Simple solution was to write a read/write function that has a buffer the 
same size as our required DV frame and all worked ok.

Hope you all have a good weekend.
Regards,
Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



