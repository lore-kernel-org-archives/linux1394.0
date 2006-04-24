Message-ID: <444D3353.8080701@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net>
In-Reply-To: <4447FDD2.70806@gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 24 13:22:03 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Maurer <Jens.Maurer@gmx.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Jens Maurer wrote:

> Further, at least my gcc 4.0 sometimes has difficulties finding out
> that the access to handle->next_packet in the "if" is actually to
> the same variable than the increment in code like this, thus no
> further memory access is necessary:
> 
>         handle->next_packet++;
>         if(handle->next_packet >= stat->config.buf_packets)
>             handle->next_packet=0;

What do you mean with this statement? I read this as that GCC generates 
assembly that fetches/stores the handle->next_packet from/to memory 
before/after each operation.

Wouldn't that be solved by introducing a local variable like this:

	 int next_packet = handle->next_packet++;
          if(next_packet >= stat->config.buf_packets)
              next_packet=0;
          handle->next_packet = next_packet;

I do find it strange however that GCC doesn't find this.

Pieter



