Message-ID: <3E14A590.2090402@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: making sure I understand loop_iterate()
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 12:49:54 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I've been playing with examples and all, now I'm actually trying to 
weave a 1394 application into a real world app, I need to make sure I 
understand something for sure about how loop_iterate() works. One of the 
traps I fell into early and still have to remind myself about is that 
the iterate/handler thing is not like a signal handler exactly. signal 
handlers are invoked asynchronously. So when it comes to multiple 
threads and the likes, one his to take extra special care to keep state 
consistent. The 1394 iso send/recieve handlers are synchronous though. 
So here's my mental model of how iterate() and a receive handler works, 
I'm looking for verification that I'm not deluding myself here.

a) When one calls loop_iterate(), one or more (or is it always just one) 
handler call backs may be executed as a result
b) the handlers are executed before code execution continues after the 
loop_iterate() call
c) if there is no data to receive, loop_iterate() will block until there is
d) to avoid blocking as in above (c), use a poll() construct to check if 
there is data, conditionally executing the loop_iterate() based on the 
result

TIA

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




