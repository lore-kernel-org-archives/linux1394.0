From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
In-reply-to: <20040929001232.2faaf045.hugo@hugovil.com>
Message-id: <20041006004025.50067944.hugo@hugovil.com>
MIME-version: 1.0
References: <1093658780.8987.11.camel@localhost.localdomain>
 <20040924085304.0841987e.hvilleneuve@cvds.com>
 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
 <20040929001232.2faaf045.hugo@hugovil.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct  5 21:42:11 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

> 
> 	I removed the CMP and AMDTP modules, and I can go further now in the plug registration process. I can see that message appear though: "Failed to get the oMPR plug for node...", and after that I get a segfault when the failover code tries to deallocate the isochronous channel (in the channel_modify function). I'm working on that segfault and I will keep you updated.
> 

	I'm still having that segmentation fault. But something is very strange before that, when I'm trying to read the local oMPR (which was correctly registered with ARM). In the arm_callback() function, with an offset of 0x900 (oMPR), I can see that the value being put into the response packet is 0xBF000001 (this is correct). But when I display the oMPR value read, I'm getting the value 0x0000FFC3, which is the src or destination address that was in the response packet.

	I looked at the libraw1394-demo code and compiled and tested it, it works fine on my machine. The only difference I can see with us is that in raw1394-demo, there is a separate application that registers the CSR memory and handle requests, and there is a separate application to read or write to that ARM-registered CSR memory region. Any ideas?

	Hugo.

-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



