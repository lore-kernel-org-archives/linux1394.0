From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: setting the port
Message-ID: <20030121234905.B2299@morpheus>
References: <3E2DAA3E.90401@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E2DAA3E.90401@keyww.com>; from tgriggs@keyww.com on Tue, Jan 21, 2003 at 12:14:54PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 20:50:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
>      do
>      {
>        if(raw1394_get_port_info(isoEjectionHandle, NULL, 0) < 0)
>       {
>            perror("raw1394_get_port_info");
>            return ERROR;
>        }
>          raw1394_set_port(isoEjectionHandle, 0);
>      } while (errno == ESTALE);

I think you can safely change the last line to
while(errno == ESTALE || errno == EINTR);

> If I understand this correctly, it gets the port info and makes sure 
> that that is simply possible. It doesn't actually do anything with the 
> info. Does it change the state of the passed handle at all?

raw1394_set_port() DOES change the state of the handle - it associates
the handle with a particular 1394 card. Before set_port() you won't be
able to do anything with the handle.

> And if an ESTALE occurs, it'll try it all again. ESTALE, that would
> occur if a bus reset took place... when? Between the get_port_info
> and the set_port? If the get_port_info fails for any reason, we of
> course bail. Now I'm presented with the need to also make it deal
> with EINTR.

I am not 100% familiar with this part of the raw1394 library, but your
description sounds correct. I assume there is a good reason that
get_port_info and set_port need to be atomic with respect to bus
resets. Hence the loop around ESTALE. 

Did you actually receive an EINTR from that code, or are you merely
trying to take precautions? I'm pretty sure you can safely make the
modification above (just check errno == ESTALE || errno == EINTR).
Not all system calls can meaningfully return EINTR; the ones you have
to worry most about are blocking I/O like read(), write(), and poll().
(note that the raw1394 library uses read() and write() extensively to
communicate with the kernel, so I wouldn't be surprised to see an
EINTR creep in somewhere).

Regards,
Dan




