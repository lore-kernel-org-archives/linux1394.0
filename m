Message-ID: <A11077E28200D51182EA00D0B775525306A57DEC@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: [PATCH] Link Fragmentation support for eth1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 12 07:15:05 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi Steve,

I had the following doubts regarding the patch:

a) I have reproduced a snippet of ether1394_encapsulate() function
below:
static inline unsigned int ether1394_encapsulate(....)
{
    ....
    switch(ftype) {
    .....
   
    default:
        hdr->sf.fg_off += adj_max_payload;
        bufhdr = (union eth1394_hdr *)skb_pull(skb, adj_max_payload);
        if(max_payload >= skb->len)
            hdr->common.lf = ETH1394_HDR_LF_LF;
        bufhdr->words.word1 = htons(hdr->words.word1);
        bufhdr->words.word2 = htons(hdr->words.word2);
        bufhdr->words.word3 = htons(hdr->words.word3);
    }

    return min(max_payload, skb->len);
}

The code under the "default" switch is essentially utilizing the last 8 
bytes of the previous fragment to store the hdr of the next fragment,
(correct ?). My doubt is, when this happening, are we sure that previous
fragment has been completely transmitted ? 

Note that our testing so far, between 2 linux boxes (x86, 2.4.20), has
not shown any problems, though. So probably I may be wrong with my 
doubt, but I just wanted to make sure.

b) In ether1394_send_gasp_packet, shouldn't the following line :
   ptask->packet = alloc_hpsb_packet(length +
                      (length % 4 ? 4 - (length % 4) : 0));
   be
   ptask->packet = alloc_hpsb_packet(0);


Cheers,
Rampi


> -----Original Message-----
> From: Steve Kinneberg [mailto:kinnebergsteve@acmsystems.com]
> Sent: Wednesday, May 07, 2003 3:25 AM
> To: Linux1394dev
> Subject: [PATCH] Link Fragmentation support for eth1394
> 
> 
> All,
> Here it is.  This patch adds link fragmentation support to eth1394 per
> RFC 2734.  What's even better is that it actually works.  I've tested
> this between a PPC board and an x86 box.  This patch applies to SVN
> version 926 and contains changes for both the linux-2.4 branch and
> trunk.  
> 
> Anyone interested in eth1394 should give this a try.
> 
> Thanks,
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve at acmsystems dot com
> 



