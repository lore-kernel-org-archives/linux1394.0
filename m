Message-ID: <3E2E322E.3050005@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: setting the port
References: <3E2DAA3E.90401@keyww.com> <20030121234905.B2299@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 21:56:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
>  >      do
>  >      {
>  >        if(raw1394_get_port_info(isoEjectionHandle, NULL, 0) < 0)
>  >       {
>  >            perror("raw1394_get_port_info");
>  >            return ERROR;
>  >        }
>  >          raw1394_set_port(isoEjectionHandle, 0);
>  >      } while (errno == ESTALE);
> 
> I think you can safely change the last line to
> while(errno == ESTALE || errno == EINTR);
> 
>  > If I understand this correctly, it gets the port info and makes sure
>  > that that is simply possible. It doesn't actually do anything with the
>  > info. Does it change the state of the passed handle at all?
> 
> raw1394_set_port() DOES change the state of the handle - it associates
> the handle with a particular 1394 card. Before set_port() you won't be
> able to do anything with the handle.

Right. But does the get_port_info set anything? Looking at the code, it 
doesn't look like it does. Though I didn't look _all_ the way through 
the executiong path. I don't understand why, even after reading the 
main.c in libraw, that a program, if it is willing to assume there is 
exactly one card present and is going to attach the handle to that card 
come heck or highwater, would need to call get_port_info().

> 
>  > And if an ESTALE occurs, it'll try it all again. ESTALE, that would
>  > occur if a bus reset took place... when? Between the get_port_info
>  > and the set_port? If the get_port_info fails for any reason, we of
>  > course bail. Now I'm presented with the need to also make it deal
>  > with EINTR.
> 
> I am not 100% familiar with this part of the raw1394 library, but your
> description sounds correct. I assume there is a good reason that
> get_port_info and set_port need to be atomic with respect to bus
> resets. Hence the loop around ESTALE.
> 
> Did you actually receive an EINTR from that code, or are you merely
> trying to take precautions? I'm pretty sure you can safely make the
> modification above (just check errno == ESTALE || errno == EINTR).
> Not all system calls can meaningfully return EINTR; the ones you have
> to worry most about are blocking I/O like read(), write(), and poll().
> (note that the raw1394 library uses read() and write() extensively to
> communicate with the kernel, so I wouldn't be surprised to see an
> EINTR creep in somewhere).

Yup. And I'd already done as you suggested. The problem after that 
though is that I get the EINTR in the get_port_info() call! Which causes 
the loop to fail, since we tolerate no errors on that call. Which would 
lead to a scary nested do{}while() thing. Wouldn't it be easier to have 
an API that was analagous to fopen()? Where the get_handle() and the 
set_port() were done in the same api?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




