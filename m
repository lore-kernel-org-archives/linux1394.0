Message-ID: <42128130.50403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Kernel lockup when plugging device after wire
References: <200502141137.37835.fcartegnie@nordnet.fr> <4210D71F.9060202@s5r6.in-berlin.de> <200502152112.56363.fcartegnie@nordnet.fr>
In-Reply-To: <200502152112.56363.fcartegnie@nordnet.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 15:11:26 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Francois Cartegnie wrote:
>> > Feb 13 11:40:43 xxx kernel: ohci1394_0: Unrecoverable
>> > error!
>> > Feb 13 11:40:43 xxx kernel: ohci1394_0: Async Req Tx
>> > Context died: ctrl[ffffffff] cmdptr[ffffffff]
[...]
> Motherboard is based on nforce 420/415 which is known buggy and gives me 
> headhaches :(
> But shall it crash kernel because of a faulty PCI bus ? Can't this error be 
> easily avoided, even if it's rare ?

I am not an expert in how the 1394 low level drivers work. But it is
indeed desirable and perhaps possible to prevent further access to the
link chip (or prevent a crash by other means) if the chip could not be
set up properly in the first place.
-- 
Stefan Richter
-=====-=-=-= --=- =----
http://arcgraph.de/sr/



