Message-Id: <200311101926.hAAJQgG6027671@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: OHCI card does not send acknowledge
In-Reply-To: <3FABF59D.5060505@ict.tuwien.ac.at>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 11:27:14 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: weihs@ict.tuwien.ac.at

On  7 Nov, Manfred Weihs wrote:
>> For some requests (around 5% to 10% of the requests) I observed this:
>> The pc sends the request packet and the other node sends ack_pending. 
>> Then (about 4 ms later) the other node sends the response packet, but 
>> the pc does not send an acknowledge. [...] In my userspace application
>> I get a timeout.
> [...] the other node somtimes did not wait long enough after the cycle
> start packet. It sent the response packet before a subaction gap after
> the cycle start packet was over. Therefore the ohci card [...] ignored it.

Is there a way for the host computer's OS to detect this
condition and work around it?

I ask because I wonder if some commonly available consumer
products exhibit just this behaviour.
-- 
Stefan Richter
-=====-=--== =-== -=-=-
http://arcgraph.de/sr/




