From: Dan Dennedy <dan@dennedy.org>
Subject: Re: found a kernel ?bug? causing libavc to fail...
References: <441F1B47.1070807@joow.be>
In-Reply-To: <441F1B47.1070807@joow.be>
MIME-Version: 1.0
Message-Id: <200603230030.32769.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 23 00:37:02 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>, freebob-devel@lists.sourceforge.net

On Monday 20 March 2006 13:14, Pieter Palmers wrote:
> I think it's a problem in the kernel - libraw interface, as Daniel
> expected. When the PC is too slow to process the responses from the
> device, the order of events gets screwed up...
>
> I put some debug statements in the kernel modules, and this is the output:

I investigated this. Recall that 1394 asynchronous transactions consist of a 
request and response "subaction" packets. Received request subactions are 
sent immediately to the raw1394 driver, which then adds it to a queue in 
queue_complete_req(), Also, recall that the FCP/AVC response is actually an 
async request. Received response subactions are queued in the ieee1394 core 
driver, and a thread processes them before sending them up to the raw1394 
driver.The reason for this is that received async responses have to be 
matched up to their request (by transaction label and node id) in ieee1394 
proper rather than the higher level raw1394 driver.

I do not believe this is really a problem for the design of asynchronous 
transaction handling in raw1394. The libavc1394 patch you sent is really a 
bug fix for some interaction between libraw1394 and libavc1394 more so than a 
workaround to the above. I claim this because I think a response subaction  
could be delivered or arrive later than the request subaction of the AV/C 
response and create the out-of-order condition as well. But I could be wrong; 
I do not spend a whole of time in the these depths of 1394.



