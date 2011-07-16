Date: Sat, 16 Jul 2011 16:26:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110716162655.7c404358@stein>
In-Reply-To: <20110711155733.4c351590@stein>
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info> <20110709235410.08004e5d@stein>
	<4E1A161D.1050304@ladisch.de> <20110711010202.32011719@stein>
	<4E1A95E0.2070402@ladisch.de> <20110711155733.4c351590@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
Cc: linux1394-devel@lists.sf.net

On Jul 11 Stefan Richter wrote:
> On Jul 11 Clemens Ladisch wrote:
> > It looks as if the device (thinks that it) loses its
> > power for some unknown reason.  
> [...]
> As for the way forward, I think I should try something with the
> reg-access-fail check moved out of the IRQ handler into all call sites
> that access SClk domain registers.

BTW, there was also a report of the Texas Instruments PCIxx21 multi
function device behaving similarly after a suspend--resume cycle:
https://bugzilla.redhat.com/show_bug.cgi?id=608544
"Toshiba Satellite lock up when resuming from suspend"
-- 
Stefan Richter
-=====-==-== -=== =----
http://arcgraph.de/sr/

