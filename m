Message-ID: <4043C797.3020909@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301225323.12070.qmail@web60301.mail.yahoo.com>
In-Reply-To: <20040301225323.12070.qmail@web60301.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 15:43:10 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Girish Wadhwani <gwadh@yahoo.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

Girish Wadhwani wrote:
> Hi,
> 
> I have a M-audio firewire 410 that I am trying to get working on
> Linux. So yes, there is audio gear out there and there are people
> interested in getting them working with Linux.
> 
> I am working on libiec61883. Groking the standards ATM.
> 
> The firewire 410 has a BridgeCo 1394 chip that has a IEC 61883
> framer. I am hoping that I can get it working when I have
> libiec61883. A problem I have run into is that the device needs
> firmware which is downloaded to it by the Windows drivers.
> 
> Cheers, Girish

I know the amdtp.c driver works with the BridgeCo chip on the streaming 
level (IEC61883-6), but you'll still need to figure out what kind of 
protocol they're using.

If you need to sniff the communication between the PC and the 410, and 
don't have access to a professional sniffer, I can recommend

	http://bitplanet.net/nosy

which is a simple sniffer I wrote for the PCILynx chipset from Texas 
Instruments.  If you have a laptop, you can get a cardbus PCILynx card 
for $39 from this page

	http://www.technowarehousellc.com/brannewfir2g.html

and you're ready to sniff the traffic.

Good luck,
Kristian



