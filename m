Message-ID: <3E2EF0F8.3010500@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: setting the port
References: <3E2DAA3E.90401@keyww.com> <20030121234905.B2299@morpheus> <3E2E322E.3050005@keyww.com> <20030122012421.A2529@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 11:30:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
>  > Right. But does the get_port_info set anything? Looking at the code,
>  > it doesn't look like it does. Though I didn't look _all_ the way
>  > through the executiong path. I don't understand why, even after
>  > reading the main.c in libraw, that a program, if it is willing to
>  > assume there is exactly one card present and is going to attach the
>  > handle to that card come heck or highwater, would need to call
>  > get_port_info().
> 
> OK, you got me there :). From my reading of the code, it looks like
> get_port_info is indeed unnecessary. So, if all you want to do is
> attach to the first card, the following should suffice:
> 
> do {
>         raw1394_set_port(handle, 0);
> } while (errno == ESTALE || errno == EINTR);
> 
> if(errno) {
>         perror("raw1394_set_port");
>         return -1;

Nope, that doesn't work. I get a

raw1394_set_port: Invalid argument

So I tried the double nested thing:

   do
     {
         do{raw1394_get_port_info(isoEjectionHandle, NULL, 0) < 0;} 
while(errno == EINTR);
         if(errno)
         {
             perror("raw1394_get_port_info");
             return ERROR;
         }
         raw1394_set_port(isoEjectionHandle, 0);
     } while (errno == ESTALE || errno == EINTR);
     if(errno)
     {
         perror("raw1394_set_port");
         return ERROR;
     }

This just goes inifinite spinning madly on the inner EINTR. Keep in 
mind, at this point in the programs life, there's a server thread that's 
been launched and is "listen()"ing for connections, a thread which is in 
SCHED_FIFO mode and is blocked waiting for iso data.

I'll try and drum up a simple program that just isolates this behavior. 
Gotta run home and get some food fuel first though. :)

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




