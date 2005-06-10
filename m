In-Reply-To: <20050609205434.GA6845@ca-server1.us.oracle.com>
References: <5b45756a0506091219539cb86b@mail.gmail.com> <20050609205434.GA6845@ca-server1.us.oracle.com>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <e539a355dd8ef4156385132af294f26b@gmail.com>
From: Hani Mustafa <hani.mustafa@gmail.com>
Subject: Re: SBP-2 target implementation
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 10 18:05:46 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net

Hello Manish,

> Having done worked on a similar project, I'm curious as to the reasons
> why you chose to do it in kernel space. My implementation is in
> userspace, and though it suffers from some performance issues, it 
> didn't
> seem like something that couldn't be overcome with some api extensions
> to libraw1394.

First off, as you implied, doing it in kernel space would really speed 
up the performance with regards to both the disk I/O and the bus 
transfers themselves. With 1394(a) I very much doubt that the 
implementation would be the bottleneck: chances are it's the bus. But 
with S800 and beyond, I don't think this will remain true anymore.

> Also, does your implementation support multiple simultaneous logins?

It does. Again, because of cable length limitations, I'm much more 
excited about this with 1394b.

Thanks for your input!

~Hani Mustafa




