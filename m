From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: IRQ rate for DV
In-Reply-To: <Pine.LNX.4.44.0210251038320.1740-100000@jeckle.adv>
Message-ID: <Pine.LNX.4.44.0210251312020.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 06:48:09 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi all,
I would like to suggest a possible change to the receiver of the dv1394 
that may relieve my problem with high interrupt and memcpy usage.

Would it be possible to use the IR Dual-Buffer mode for packet reception,  
keeping the first buffer length at 8 bytes (for the header) and 
leaving the second buffer for payload. 
This would strip out all empty packets for us an mean that the memcpy in 
frame_put_packet was no longer necessary.

I've only been looking at the issue for a couple of days now, so some 
pointers as to why this may be a bad idea would be appreciated.

Thanks,
Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



