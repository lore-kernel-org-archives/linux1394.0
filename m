Message-ID: <3DB30405.1000102@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <20021020191121.GL696@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 12:30:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
>>So I added more transparency to the core and took advantage of that 
>>mechanism in my extensions to raw1394, that allow response generation 
>>from user space.
> 
> 
> Basically this part allows for userspace level implementations of
> devices, correct?

It allows the implementation of all kinds of applications, that handle 
asynchronous requests in userspace and generate the responses. So you 
need this, if you want to serve read requests from user space (for write 
request, you might be able to handle them similar to our fcp mechanism 
in some applications).

Manfred




