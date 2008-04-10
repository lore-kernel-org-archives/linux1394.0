Message-ID: <47FEA2C6.8080803@s5r6.in-berlin.de>
Date: Fri, 11 Apr 2008 01:29:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: agere fw323 + GOF repeaters regression
References: <20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
In-Reply-To: <20080410190809.GA20113@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Philippe De Muyter wrote:
>>>> Given that I know now that both the old old stack and the juju stack
>>>> work with with my fw323 + gof repeaters, but that the old old stack
>>>> comes with a very old linux and that the new stack is not yet ready
>>>> for iidc,
...
> Linux version 2.6.25-rc5

2.6.25-rc's firewire stack should actually work fairly well with IIDC.

Unless I'm forgetting something, the only missing bits are (a) packet 
time stamps, (b) isochronous resource allocation and deallocation by 
ioctl()s on the camera's /dev/fw*.

Nevertheless it would be good to track down this async speed problem 
with the ieee1394 stack.
-- 
Stefan Richter
-=====-==--- -=-- -=-==
http://arcgraph.de/sr/



