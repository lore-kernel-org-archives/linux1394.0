Message-ID: <3E93B33B.3000309@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: How to synchronize two (or more) data streams
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  8 22:45:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I need to synchronize the output on one isochronous stream, with the 
input on one or more other input isoc streams. We have a processor that 
recieves data from multiple sources, via isoc channels. It processes 
that incoming data, and produces a new single output stream. The output 
stream will have a determined delay between it and the incoming data 
points. This time delay can be mapped nicely onto the 1394 bus 
frequency, but I need a way of sychronizing it. Of course, our 
processing of the data is "bursty", since that's how the rawiso api 
works. And that's fine. That's actually nice because it means that we 
can take our time and deal with slop in serializing that output back 
into the bus. It seems that to do this robustly though, I need access to 
more than just the cycle counter, since it rolls every second. I have to 
deal with the fact that the input streams can drop on and off at any 
time, and get sync'ed when they do. Any suggestions or ideas?

TIA

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




