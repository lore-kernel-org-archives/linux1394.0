Subject: ohci1394 trm and rcv tasklet scheduling and unsolicited response
	msgs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1053374793.1903.4045.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 13:07:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

While testing the link fragmentation code on my setup I've noticed the
occurrence of "unsolicited response" message that shouldn't be
happening.

My setup is a 200Mhz PPC (IBM 405GP) with an OHCI card that has a
max_rec of 1K, and a 1.6GHz Athlon PC with an OHCI card that has a
max_rec of 2K.  The "unsolicited response" messages only happen on the
slower PPC machine.

I've noticed that the response is a write block response message with a
tlabel that was just sent according to a FireWire snooper.  The 1394
code running on the PPC machine, however, is not notified that a write
block request with a given tlabel was sent until after the associated
response message was received.  In essence, the code running on the PPC
is trying to handle the response message before it knows that it was
sent.

What I believe is happening is that the interrupt routine is handling
both the completion of the request transmission and handling the
reception of the associated response message in the same interrupt. 
When the the request is sent, dma_trm_tasklet() is scheduled, and when
the response message is received, dma_rcv_tasklet() is also scheduled. 
However, it would appear the dma_rcv_tasklet() gets executed before
dma_rcv_tasklet() which results in the problem noted above.

For eth1394 this is not a data integrity problem, it only slows things
down a little bit while the node that gets the unsolicited response
waits for associated write request packet that was sent to go through
the abort timeout sequence.  However, it may prove to be a potential
data integrity problem for other protocols or any user of read
request/response.

Is there any way to ensure that if both tasklets get queued up for
execution that we can guarantee that the dma_trm_tasklet() executes
before dma_rcv_tasklet()?

Thanks for any help anyone can provide.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




