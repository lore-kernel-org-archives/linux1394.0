Message-ID: <3E1B612C.5070203@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: iso xmission and timing questions
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan  7 15:23:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

OK, I'm cool on the iso xmission stuff (thanks to replies I recieved on 
that question).

Now I've got to write some iso xmission code. I need to write a little 
program that emulates some hardware. Said hardware process N bytes every 
250 microseconds. Each time it acrues, 256 bytes of data, it will xmit 
it. If in one 250 usec period, it accrues more than 256 bytes, it will 
send multiple packets, all of size 256. I know I wont be able to get a 
real time 250 usecs on Linux (at least not with a RT component), and 
that's fine, I'll just average it and use good ol brute force spins to 
approximate the edges. What's not clear to me is how I actually drive 
the data. Do I just call loop_iterate() 1 or more times? Why do I have 
to do the poll() in there then? Could I do this differently, but somehow 
tie it into an irq_interval of 2? I think the thing that's confusing me 
I guess is how a loop_iterate call interoperates with the irq_interval 
code. I know that loop_iterate() for recieve may actually result in 1 or 
more handler activations--is the same true for writing (it doesn't 
really make sense if so). Yes, I'm going to be doing multiple channels 
for this one.

The other problem is similiar, but it involves no buffering. I want to 
xmit a fixed size of data on a fixed period. Can I just set the 
irqhandler appropriately and then forever loop on loop_iterate()? This 
one's just one channel.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




