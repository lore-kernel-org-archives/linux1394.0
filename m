From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 link fragmentation
Message-ID: <20030328131202.GJ12608@phunnypharm.org>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 05:14:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

@@ -1073,13 +1192,15 @@
 {
        struct hpsb_packet *p;

-       p = alloc_hpsb_packet(0);
+       //p = alloc_hpsb_packet(0);
+       p = alloc_hpsb_packet(tx_len + (tx_len % 4 ? 4 - (tx_len % 4) : 0));
        if (!p)
                return NULL;

        p->host = host;
        p->node_id = node;
-       p->data = (quadlet_t *)skb->data;
+       //p->data = (quadlet_t *)skb->data;
+       memcpy(p->data, (quadlet_t *)skb->data, tx_len);
        p->generation = get_hpsb_generation(host);

        p->tlabel = get_tlabel(host, node, !in_interrupt());


Why are you creating a situation where we alloc space for the same data
twice, and memcpy? That's a performance hit I'd rather avoid in a
networking device layer.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



