Message-ID: <40EADD52.2090001@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: race in ohci1394 - patch
References: <31DD4FA2CFF44C48948829E84CFCDCA068E17D@exnsw2-syd.nexus.csiro.au>
In-Reply-To: <31DD4FA2CFF44C48948829E84CFCDCA068E17D@exnsw2-syd.nexus.csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  6 10:13:05 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Keith.Bengston@csiro.au wrote:
> Hi,
> 
> I think there a race in the ohci1394.c code which services interrupt 
> requests from Isohronous Receive contexts. The symptom I see is that 
> IsoRx contexts occasionally stop by themselves and the application gets 
> no further data until the device is closed and re-opened. After the 
> problem occurs, I find the context control register has 
> run=1,wake=0,dead=0,active=0.
> 
> The ohci1394 1.1 spec indicates that when appending to a running 
> context, the Z field update has to be done before setting the Wake bit 
> (section 3.2.1.2). If the Wake bit were to be set before the Z update, 
> and if the hardware happened to be looking at those bits at just the 
> wrong time, it is possible for the hardware to clear the Wake bit and 
> find Z not updated (figure 3.3). This would cause the hardware to clear 
> the active bit in the context control register, and stop receiving new 
> data. Since the wake bit would be clear, the context would not re-awaken 
> when new data was received. No further interrupts would be generated, 
> and everything would stop. 
> 
> I think the problem is due to out-of-order writes of the Z update and 
> the Wake bit, as seen from the point of view of the ieee1394 interface 
> hardware. The patch below shows a single line change to the 
> "insert_dma_buffer" routine that seems to fix the problem. The 2.4 
> kernel code and the 2.6 code are itentical in this area.

Could this affect isoch write as well? We run apps that may have 4 isoch 
read threads running and one writing. Periodically, the write will just 
stall. And we have to throw the handle away and build up a new one to 
get it talking again.

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




