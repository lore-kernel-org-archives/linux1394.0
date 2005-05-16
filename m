Message-ID: <42892FD8.7070300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Possible bug signed vs. unsigned
References: <1114653512.7111.216.camel@gaston>
In-Reply-To: <1114653512.7111.216.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 16:45:16 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>

Benjamin Herrenschmidt wrote on 2005-04-28:
> ieee1394_core.h contains these definitions in struct hpsb_packet:
> 
>         /* These are core internal. */
>         signed char tlabel;
>         char ack_code;
>         char tcode;
> 
> Should ack_code and tcode be either explicitely signed or explicitely
> unsigned ? I've seen a patch by paulus making ack_code explicitely
> signed a while ago, but it seem to have never made it in.
> 
> (FYI: On some archs, like ppc, char is unsigned by default)

The ack_code seems to be treated a bit sloppy. ohci1394.c and pcilynx.c 
use u32 variables for the acks and pass them down to hpsb_packet_sent(), 
thereby casting it to int. There it is cast to char. I am not sure how 
the four ACKX_ values survive this. Do we perhaps rely on gcc-specific 
behaviour here?

ohci1394's packet_swab() and packet_length() use tcode as an offset into 
arrays without boundary checks. I.e. ohci1394.c trusts the upper layers 
to pass down only valid transaction codes.
-- 
Stefan Richter
-=====-=-=-= -=-= =---=
http://arcgraph.de/sr/



