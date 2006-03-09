Message-ID: <441130DB.7020805@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <4411FF7B.5060009@papillon.ru>
In-Reply-To: <4411FF7B.5060009@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  9 23:59:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
...
> it could work all day or night but when crond 
> started my system crashed. I understand that in the moment of start 
> crond the load of my system increase and may be for example there is 
> some interrupts handling problems or maybe something else.

Or the driver corrupted memory.

> What i have to do to find out how to solve this trouble ?
> Kernel 2.4.29, Mandrake 8.2

Enable debugging options in the kernel configuration. I don't know which 
are available for Linux 2.4; there are several in Linux 2.6.
-- 
Stefan Richter
-=====-=-==- --== -=-=-
http://arcgraph.de/sr/



