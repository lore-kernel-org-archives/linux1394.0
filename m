Subject: Re: bug in iec61883_plug_get ?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41B1D492.3020807@joow.be>
References: <41B1D492.3020807@joow.be>
Message-Id: <1102170652.3794.86.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 06:37:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: ddennedy@users.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2004-12-04 at 15:15 +0000, Pieter Palmers wrote:
> Could it be that there is a bug in plug.c:
> 
> int
> iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t 
> *value)
> {
>     quadlet_t temp; /* register value */
>     int result;
>    
>     result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
> sizeof(temp), &temp);
>     if (result >= 0)
>         *value = ntohl(temp); /* endian conversion */
>     return result;
> }

I wrote this function a long time ago where it has lived in libplug1394
within libavc1394 and never had a problem.

> 
> I would think the line
>     result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
> sizeof(temp), &temp);
> should be changed into:
>     result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
> sizeof(quadlet_t), &temp);
> 
> sizeof(temp) equals 65535 on my machine, and my FW device doesn't seem 
> to accept this value.

eh? It is perfectly fine to use the sizeof operator with an identifier.
I just did a printf test, and it yields 4 on my machine. Strange.





