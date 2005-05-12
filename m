From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Rules for Dropping packages?
MIME-Version: 1.0
Message-Id: <200505122049.47497.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 12 11:50:44 2005
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello,

today I realized probably a conceptional problem in the raw1394 
infrastructure. What happens if raw1394_loop_iterate isn't called frequently 
enough? In my case ARM (async transfer) feature + FCP handling it seems to 
acumulate the incomming packages in some kind of a queue inside the Raw1394 
kernel mode driver. Do you think it is the right way? In my opinion there 
should be a hyphenation point. How about dropping some entire buffers?
The problem with the current implementation is after beeing pretty slowly the 
PC starts to write these buffers to disk and then it never returns. So the 
computer becomes unusable. The same behaviour is the case if some you try to 
debug raw1394 code with gdb. The entire user space process is halted by 
SIGINT and the kernel driver goes on with data acquisition and the buffers 
are still filled. My software is build on top of the libraw1394 and it uses a 
Thread to call raw1394_loop_iterate. This thread is gone to sleep in this 
case, too. Any ideas for this problem? Maybe I am doing something wrong.

with best regards
Matthias



