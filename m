Message-ID: <45FA67F2.608@s5r6.in-berlin.de>
Date: Fri, 16 Mar 2007 10:48:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 8216] New: packet->header_size is not consistent with
	packet->header?
References: <200703160652.l2G6qrJo009551@fire-2.osdl.org>
In-Reply-To: <200703160652.l2G6qrJo009551@fire-2.osdl.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

(Forwarded for the list. I will respond only at bugzilla.)

On 3/16/2007 7:52 AM, bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=8216
> 
>            Summary: packet->header_size is not consistent with packet-
>                     >header?
>     Kernel Version: 2.6.20
>             Status: NEW
>           Severity: high
>              Owner: drivers_ieee1394@kernel-bugs.osdl.org
>          Submitter: loveminix@yahoo.com.cn
> 
> 
> Distribution: kernel
> 
> Problem Description:
> 
> When I'm inspecting ieee1394 source code, I found that in struct hpsb_packet, 
> field header is the header of the packet, and header_size is the size of the 
> header. They should always keep consistent. However, I found one place where 
> they are not updated consistently:
> 
> drivers/ieee1394/ieee1394_core.c:149
> struct hpsb_packet *hpsb_alloc_packet(size_t data_size)
> {
>     struct hpsb_packet *packet = NULL;
> 
>     skb = alloc_skb(data_size + sizeof(*packet), GFP_ATOMIC);
> 
>     memset(skb->data, 0, data_size + sizeof(*packet));
> 
>     packet = (struct hpsb_packet *)skb->data;
>     packet->skb = skb;
> 
>     packet->header = packet->embedded_header;
>     packet->state = hpsb_unused;
>     packet->generation = -1;
> 
> }
> 
> in the piece of code, skb->data is first memset to zero, and then packet points 
> to it, so now all the fields in packet are zero. Then packet->header got a 
> valid value, but packet->header_size isn't updated together. This might cause 
> serious consistency problems.
> 
> Steps to reproduce:
> 
> I found this suspicious spot with the help of a code-checking tool.
> 
> ------- You are receiving this mail because: -------
> You are the assignee for the bug, or are watching the assignee.


-- 
Stefan Richter
-=====-=-=== --== =----
http://arcgraph.de/sr/



