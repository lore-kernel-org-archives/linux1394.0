From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <1064084332.20041115212810@php-site.de>
Subject: Re: complete crash with SMP
In-Reply-To: <20464.1100516962@www22.gmx.net>
References: <20464.1100516962@www22.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 15 12:26:02 2004
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: martinvseverdingen@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

Hello,

since Martin and I have almost the same application (asynchronous
transfers, ARM and SMP) we encounter the same problems.

> transfers. Everything works pretty fine on a UP-machine. The kernel version
> doesn't really matter, since the calls to raw1394 are pretty much basic stuff.
I must disagree. The kernel version is important. Today I could find a
big difference between 2.4.22 and 2.6.x (I used 2.6.4, 2.6.7, 2.6.8.1
and 2.6.9). When I used 2.4.22 with the appropriate ieee1394-stack
everything worked pretty fine, so now I think there is just a locking
left because the scheduler significantly changed between 2.4 and 2.6.
That means somewhere in the stack is an unsolved race condition. I
think symetric processing in the ieee1394 stack is not useful because
the firewire bus is a serial bus and there should be no need for real
SMP.

> PS.: I though Daniel Drake's copy_from_user Patch may help unfortunately it
> didn't ....
Obviously this patch doesn't work because loop_iterate is definitefly
not called. I wrote a small command line C-program that calles
loop_iterate only in one defined scope and I don't break the program
in this case. I just don't call arm_unregister and don't stop the
device. That means the device writes still to the address range after
the program was finished. That is the case where the complete machine
hangs. It looks not like a memory corruption because the screen is
just locked. Excessive debugging doesn't tell enough (see Martin's
post). The PC crashes on different parts. There is this task_schedule
function in the ohci it looks like the stack locks somewhere after
this call.
Does anyone has a debugging idea? Any help is appreciated. I will try
to put some more debugging messages into raw1394. I believe (it's just
a guess) the lookup takes place in raw1394_read().

best regards
Matthias





