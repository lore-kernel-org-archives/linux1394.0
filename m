From: Unrau Alexander <unrau@papillon.ru>
Subject: Interrupts can be too long forbidden in raw1394
Message-Id: <20050201233133.25a60ddc.unrau@papillon.ru>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 10:37:03 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

It is possible in arm_{get|set}_buf() functions when size of copied
block data is big.

These functions have next skeleton:
{
    ...
    spin_lock_irqsave(&host_info_lock, flags);
    ...
    copy_to_user();
    ...
    spin_unlock_irqrestore(&host_info_lock, flags);
    ...
}


In my case there is a following:

1. User space programm registered big ARM buffer (above 2MBytes * 2frames)
2. User space programm start (over FCP commad) transfer data from
   My custom 1394 device.
3. My custom 1394 device (CCD camera) send frame by frame (7.5fps) with
   async write transaction with 2k data payload. After transmit one frame
   it send FCP response what frame transfered to buffer X and start transfer
   next frame to buffer Y.
4. User space programm call arm_get_buf() to get new frame with above
   2MBytes size parameter.

On my desktop of problems was not.
But at start it process on notebooks next messages have appeared in 
kernel log info files with frequency equal fps:
"Waking dma ctx=0 ... processing is probably too slow"

First I tried to increase AR_REQ_NUM_DESC and AR_RESP_NUM_DESC up to 16
in ohci driver, but it has not effect.
Then I have understood that a problem in cleared interrupts
in arm_get_buf() function.

While I have solved a problem having split one call arm_get_buf() on some.


On my P4 1.7GHz desktop copying 2Mb (with memcpy()) occurs about 5ms.
And I think that this very big time for an cleared interrupts state.
At such delays in some situations are possible backlogs of time, etc.


-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



