Message-ID: <40BDC917.2030508@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: amdtp streaming problem
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>	<20040420092444.1eca543f.hvilleneuve@cvds.com>	<1083034358.1923.60.camel@kino.dennedy.org>	<20040427092740.3663f7c4.hvilleneuve@cvds.com>	<1083073361.25289.83.camel@kino.dennedy.org>	<20040427101552.04abe7df.hvilleneuve@cvds.com>	<1083150117.1577.12.camel@62.79.102.158.adsl.arc.worldonline.dk>	<20040429011841.4a895840.hugo@hugovil.com>	<1083237869.1452.3.camel@62.79.102.158.adsl.arc.worldonline.dk> <20040529155519.3f75a4d6.hugo@hugovil.com>
In-Reply-To: <20040529155519.3f75a4d6.hugo@hugovil.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  2 05:35:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Hugo,

Yep, looks cool, applied.

Thanks,
Kristian

Hugo Villeneuve wrote:
> Hi Kristian, I have finally managed to try the new rawiso API to
> stream audio. I'm sending you a patch to correct a problem I found
> (the patch is against trunk version, revision 15). I'm now able to
> stream correctly :)
> 
> ChangeLog: -The TAG field in the isochronous header was hardcoded to
> 0, which means that no CIP headers are present. Changed this to '1'. 
> -Added raw1394handle_t parameter to iec61883_cip_fill_header()
> function in order to correctly set the SID bit (raw1394handle_t is
> needed to call raw1394_get_local_id). -Changed the AM824 label 0x40
> for IEC61883_AM824_LABEL_RAW_16BITS (0x43)
> 
> Hugo.
> 




