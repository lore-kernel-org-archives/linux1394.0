Message-ID: <3F79AE1A.9070505@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Incremental Bus Scan
References: <OF3D8275AE.E5731CB6-ONC1256DB1.00234BAB-C1256DB1.00237FEF@gom.com>
In-Reply-To: <OF3D8275AE.E5731CB6-ONC1256DB1.00234BAB-C1256DB1.00237FEF@gom.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 30 09:25:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: T.Evers@gom.com
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

T.Evers@gom.com wrote:
> >Except, you can't physically 
> >unplug+plug that fast... what, sub-milisecond plug-action? :-)
> 
> I've seen that already, when poor Cable connectors are used e.g. the small 
>  Laptop connectors, and you fiddle with the cable.

I wasn't very clear there; what I meant is that if you can unplug one 
device and then plug another device before we handle the first bus reset 
interrupt, the algorithm will get confused and think it's the same device.

> Man you wouldn't believe how this bus can reset.

Yeah, I have the laptop connectors too :-)

Kristian




