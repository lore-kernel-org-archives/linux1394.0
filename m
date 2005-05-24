Subject: Re: [Freebob-devel] libavc1394 endianness bug
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4288B198.7050308@esat.kuleuven.ac.be>
References: <4288B198.7050308@esat.kuleuven.ac.be>
Message-Id: <1116943868.30318.71.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 24 07:22:20 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <ppalmers@esat.kuleuven.ac.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Freebob-devel <Freebob-devel@lists.sourceforge.net>

On Mon, 2005-05-16 at 16:43 +0200, Pieter Palmers wrote:
> I've discovered what I believe to be a bug in libavc1394, 
> avc1394_transaction_block. When doing the endianness conversion, the 
> library assumes that the response is as long as the command, which isn't 
> always true, especially when dealing with descriptors. See attached 
> patch for details.
[...]
>                       g_fcp_response_length=length/sizeof(quadlet_t);
>                       /* check if floor'ed*/
>                       if(g_fcp_response_length*sizeof(quadlet_t)<length) {
>                               g_fcp_response_length+1;
>                       }

I applied the patch, but this part as:
g_fcp_response_length = (length + sizeof(quadlet_t) - 1) /
sizeof(quadlet_t);





