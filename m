Message-ID: <4A87E2BE.7030807@joow.be>
Date: Sun, 16 Aug 2009 12:43:10 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <679454181.5166291250419205072.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <679454181.5166291250419205072.JavaMail.root@zimbra1-e1.priv.proxad.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: linux1394-devel@lists.sourceforge.net

Olivier Cloirec wrote:
> Hi Pieter,
> 
> Thanks for the advice.
> I will check this soon. I will try other "quality" cables too and if it 
> comes from the board, perhaps a IOI-1394TT would be Ok.
> As far as I can remember, the card worked at S100 and S200 with this 
> configuration:
> Audio -- OHCI (linux) -- OHCI (Windows)
> where OHCI driver was set to S100 or S200, thanks to Stefan advice.

The question is whether this setting will force the PHY to act as an 
S200 device when passing on traffic from other nodes, or whether this 
setting will only affect the traffic the node itself generates.

Greets,

Pieter



> 
> I keep you informed if something new.
> 
> Olivier
> 
> ----- "Pieter Palmers" <pieterp@joow.be> a écrit :
>  > Olivier,
>  >
>  > You should check the PHY chip on your board, and see if it is one that
>  > can do S400. Some audio devices don't work with < S400, even for async
>  > traffic.
>  >
>  > I have a PCILynx card too that I cannot use for nosy-ing specific audio
>  > devices because the PHY can only do S200, and the audio cards won't work
>  > with anything less than S400.
>  >
>  > Greets,
>  >
>  > Pieter
>  >




