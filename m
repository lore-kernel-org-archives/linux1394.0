From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 link fragmentation
Message-ID: <20030331065445.GE28258@phunnypharm.org>
References: <A11077E28200D51182EA00D0B77552530566F776@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B77552530566F776@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 22:57:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> You are right. But the reason I changed it is given below, please 
> correct me if I am wrong:
> 
> If we set p->data = skb->data, then when free_hpsb_packet() is called,
> it ends doing a kfree(packet->data), and then later eth1394 also does
> a dev_kfree_skb() on that skb. And I feel that was causing the crash
> Steve referred to in his initial mail.

Whoa, I don't like the look of this at all. For now, I would prefer that
you set packet->data to NULL before calling free_hpsb_packet(). I want
to fix this alloc/free thing so that free at the very least checks
data_size before calling kfree on packet->data. I know kfree can handle
NULL's, but that's not the point.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



