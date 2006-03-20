Message-ID: <441F1B47.1070807@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: found a kernel ?bug? causing libavc to fail...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 20 13:15:09 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freebob-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

I think I spotted the bug causing the libavc trouble... (one of them)

First of all note that the FCP transactions should be serialized, 
because there is no way to tie the request to the device response. 
apparently it is assumed that the initiator of the FCP request 
serializes the requests. In this case the ieee1394 kernel modules should 
do this (i don't know if they do at this point). This could explain the 
fact that our test program fails when two instances are run at the same 
time. So I tried serializing things in libavc, but that didn't work 
neither. It seemed to to take a little longer for them to fail, but 
nevertheless they did. I also noticed that a single instance would also 
fail (time-out) if there is some system load (e.g. switching X11 
windows), but the messages were sent by the device (and as I would 
discover later on, also received by the kernel). So I digged a little 
deeper.

I think it's a problem in the kernel - libraw interface, as Daniel 
expected. When the PC is too slow to process the responses from the 
device, the order of events gets screwed up...

I put some debug statements in the kernel modules, and this is the output:

The thing to notice is that in the bad transaction, the request_complete 
'event' with type 10002 (RAW1394_REQ_FCP_REQUEST) is queued before the 
one with type 101  (RAW1394_REQ_ASYNC_WRITE). When this situation 
occurrs, the poll() fails to indicate the presence of new data and it 
times out.

<good transaction>
raw1394:raw1394_write enter
raw1394:  write type = 201
raw1394:        misc = 1
raw1394:handle_fcp_listen called
raw1394:queue_complete_req enter 201
raw1394:queue_complete_req exit
raw1394:handle_fcp_listen exit
raw1394:raw1394_write exit
raw1394:raw1394_read enter
raw1394:raw1394_read exit type=201
raw1394:raw1394_write enter
raw1394:  write type = 101
raw1394:        misc = 0
raw1394:write_request called
raw1394: FFC09110
raw1394: block
ieee1394: send packet (header) at S400: ffc09110 ffc1ffff f0000b00 00080000
ieee1394:             (data  ) at S400: 0002ff01 ffffffff
ieee1394:    tlabel=24, rt=1, tcode=1
raw1394:raw1394_write exit
raw1394:raw1394_read enter
ieee1394: received packet: ffc19120 ffc00000 00000000
ieee1394:    tlabel=24, rt=1, tcode=2
raw1394:queue_complete_req enter 101
raw1394:queue_complete_req exit
raw1394:raw1394_read exit type=101
raw1394:raw1394_poll enter
raw1394:raw1394_poll wake
raw1394:raw1394_poll exit 104
ieee1394: received packet: ffc11110 ffc0ffff f0000d00 00080000
ieee1394:    tlabel=04, rt=1, tcode=1
raw1394:fcp_request called
raw1394:queue_complete_req enter 10002
raw1394:queue_complete_req exit
raw1394:fcp_request exit
ieee1394: send packet (header) at S400: ffc01120 ffc10000 00000000
ieee1394:             (data  ) at S400:
ieee1394:    tlabel=04, rt=1, tcode=2
raw1394:raw1394_poll enter
raw1394:raw1394_poll wake
raw1394:raw1394_poll exit 145
raw1394:raw1394_read enter
raw1394:raw1394_read exit type=10002
raw1394:raw1394_write enter
raw1394:  write type = 201
raw1394:        misc = 0
raw1394:handle_fcp_listen called
raw1394:queue_complete_req enter 201
raw1394:queue_complete_req exit
raw1394:handle_fcp_listen exit
raw1394:raw1394_write exit
raw1394:raw1394_read enter
raw1394:raw1394_read exit type=201
</good transaction>

<bad transaction>
raw1394:raw1394_write enter
raw1394:  write type = 201
raw1394:        misc = 1
raw1394:handle_fcp_listen called
raw1394:queue_complete_req enter 201
raw1394:queue_complete_req exit
raw1394:handle_fcp_listen exit
raw1394:raw1394_write exit
raw1394:raw1394_read enter
raw1394:raw1394_read exit type=201
raw1394:raw1394_write enter
raw1394:  write type = 101
raw1394:        misc = 0
raw1394:write_request called
raw1394: FFC09510
raw1394: block
ieee1394: send packet (header) at S400: ffc09510 ffc1ffff f0000b00 00080000
ieee1394:             (data  ) at S400: 0002ff01 ffffffff
ieee1394:    tlabel=25, rt=1, tcode=1
raw1394:raw1394_write exit
raw1394:raw1394_read enter
ieee1394: received packet: ffc19520 ffc00000 00000000
ieee1394:    tlabel=25, rt=1, tcode=2
ieee1394: received packet: ffc11510 ffc0ffff f0000d00 00080000
ieee1394:    tlabel=05, rt=1, tcode=1
raw1394:fcp_request called
raw1394:queue_complete_req enter 10002
raw1394:queue_complete_req exit
raw1394:fcp_request exit
ieee1394: send packet (header) at S400: ffc01520 ffc10000 00000000
ieee1394:             (data  ) at S400:
ieee1394:    tlabel=05, rt=1, tcode=2
raw1394:queue_complete_req enter 101
raw1394:queue_complete_req exit
raw1394: more than 1 entry in list (2)
raw1394:raw1394_read exit type=10002
raw1394:raw1394_read enter
raw1394:raw1394_read exit type=101
raw1394:raw1394_poll enter
raw1394:raw1394_poll wake
raw1394:raw1394_poll exit 104
raw1394:raw1394_poll enter
raw1394:raw1394_poll wake
raw1394:raw1394_poll exit 104
</bad transaction>


So now on to solving this... (ideas are welcome).

I think it is possible to implement a workaround in libavc, but maybe 
this problem has consequences for other raw1394 users too.

Pieter




