Message-ID: <3DAD9CCB.4010305@mobileye.com>
From: Eyal Bagon <eyal@mobileye.com>
MIME-Version: 1.0
Subject: Re: debugging IEEE1394
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org> <3DAD6F5E.9000209@mobileye.com> <20021016135719.GQ5613@phunnypharm.org> <3DAD8E2A.3060208@mobileye.com> <20021016161014.GS5613@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 10:08:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

hello

it seems that we are getting closer - I received :

<7>ohci1394_0: Received OHCI evt_* error 0x3
<3>ieee1394: ConfigROM quadlet transaction error for node 00:1023

where should I look next ?

thanks for the patience
Eyal

Ben Collins wrote:
>>    Nodes connected : 2
>>    Nodes active    : 2
> 
> 
> Check /var/log/messages. Seems you have an active node that isn't probed
> for some reason. I suspect this is what is causing you problems.
> 





