Message-ID: <3E1CA900.7080902@maasdigital.com>
From: Dan Maas <dmaas@maasdigital.com>
MIME-Version: 1.0
Subject: Re: Did anybody ever test the benchmark of 1394 ?
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk> <3E1C9011.3090008@keyww.com> <20030108164214.A21495@morpheus> <3E1C9E37.40109@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 14:38:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

> I rarely get dropped packets, but they do occur in some cases. 
> Sometimes, _but not always_, they occur right before the infinite block. 

Ah OK, and the "infinite block" refers to that problem with exceeding 
the OHCI card's bandwidth limit? (I really should do something about 
that...)

> How much difference can card vendor make? These two cards are like 2 
> years old and were pretty low budg.

The OHCI card shouldn't matter, I was talking about your CPU... I have 
been using a 1.3GHz Athlon. A slower CPU might not be able to handle as 
high a packet rate.

Regards,
Dan




