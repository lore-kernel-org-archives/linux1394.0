Message-ID: <A11077E28200D51182EA00D0B77552530566F776@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: eth1394 link fragmentation
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 19:20:26 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Ben Collins' <bcollins@debian.org>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> 
> @@ -1073,13 +1192,15 @@
>  {
>         struct hpsb_packet *p;
> 
> -       p = alloc_hpsb_packet(0);
> +       //p = alloc_hpsb_packet(0);
> +       p = alloc_hpsb_packet(tx_len + (tx_len % 4 ? 4 - 
> (tx_len % 4) : 0));
>         if (!p)
>                 return NULL;
> 
>         p->host = host;
>         p->node_id = node;
> -       p->data = (quadlet_t *)skb->data;
> +       //p->data = (quadlet_t *)skb->data;
> +       memcpy(p->data, (quadlet_t *)skb->data, tx_len);
>         p->generation = get_hpsb_generation(host);
> 
>         p->tlabel = get_tlabel(host, node, !in_interrupt());
> 
> 
> Why are you creating a situation where we alloc space for the 
> same data
> twice, and memcpy? That's a performance hit I'd rather avoid in a
> networking device layer.

You are right. But the reason I changed it is given below, please 
correct me if I am wrong:

If we set p->data = skb->data, then when free_hpsb_packet() is called,
it ends doing a kfree(packet->data), and then later eth1394 also does
a dev_kfree_skb() on that skb. And I feel that was causing the crash
Steve referred to in his initial mail.

Cheers,
Rampi



