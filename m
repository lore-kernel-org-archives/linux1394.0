Message-ID: <418FF265.1040707@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Nosy Missing Packets
References: <e2e1047f041108000263d1089d@mail.gmail.com>
In-Reply-To: <e2e1047f041108000263d1089d@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  8 14:30:34 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: girish wadhwani <girish.wadh@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

girish wadhwani wrote:
> Hi,
> 
> I am unable to see packets send out sent out by the root node using
> nosy. I am running 2.6.8.1 with the subversion version of nosy. I
> connected my pcilynx card to a ohci card. Another port of the ochi
> card is connected to an M-Audio FW410. I see the read responses by the
> 410 but I don't see the requests going out. Any suggestions ?

Girish,

I haven't seen this behaviour before.  What happens if you put the FW410 
between the OHCI card and the PCI Lynx card?  Shouldn't matter, it's 
just a wild guess.

cheers,
Kristian



