Message-ID: <5325ABE6.2060303@hurleysoftware.com>
Date: Sun, 16 Mar 2014 09:49:26 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2] firewire: ohci: fix probe failure with Agere/LSI
	controllers
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>	<53173618.6070105@hurleysoftware.com>	<20140306203904.256ac82a@stein>	<53219AAB.4050605@hurleysoftware.com>	<20140313145925.24db83a7@stein>	<5321E9DB.7050200@hurleysoftware.com>	<20140313203920.4d91b481@stein>	<53220C62.1070201@hurleysoftware.com>	<20140314155537.59b213a1@stein>
	<20140314190057.524d4a9a@stein>
In-Reply-To: <20140314190057.524d4a9a@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 03/14/2014 02:00 PM, Stefan Richter wrote:
> (dropped Cc: stable)
> On Mar 14 Stefan Richter wrote:
>> Meanwhile I tried to reproduce the issue with my two newly added FW643-e2,
>> doing several cold boots, several warm boots, and a large number of
>> modprobe -r/ modprobe cycles, but the failure did not come up yet.
>
> PS:
> I tried with CONFIG_HZ=1000 as well as with 100, which I presume has
> negligible effect on msleep(50) in ohci_enable but could affect
> read/write_phy_reg with their  msleep(1).  Furthermore I had one of
> the two FW643-e2 connected with a Terratec Phase X24FW with TSB41AB2 1394a
> phy during the tests, and the other one not connected to any other phy.
>
> Anyone have an idea how I could increase the likelihood to hit the
> problem?

I've made some discoveries by instrumenting the phy reg functions
and changing the delay to wait for LPS.

1. The reason the phy register accesses fail _after_ enabling the link
    is because the PHY is in bus reset mode so the PHY-link interface
    is stuck with the PHY indicating bus reset.

    cat /proc/interrupts shows about 1M interrupts on that IRQ

    The bus reset is never acked by us because either we missed the self ID
    already (because the link was disabled) or there wasn't a self ID
    phase.

    [Aside: this open interrupt design in 1394 is a flaw. We should ack the
     interrupt if it would otherwise never be acked. Ideas? ]

2. Clearing spurious bus reset interrupts after enabling the link is
    pointless; I have captured failures where phy reg 1 read is successful
    but phy reg 5 read unsuccessful, and where both were successful but
    no self id occurred (see #3 below).

3. After some length of time with the PHY in bus reset mode, it quits
    bus reset mode and parks the PHY state machine, indicating a state
    machine timeout.

    The phy regs can be read and written again, but initiating a bus
    reset does not generate a self id (and I'm not sure if it even
    actually initiates a bus reset).

    The PHY state machine timeout is not cleared by software reset.
    We should clear this as part of the ohci_enable(). Currently,
    only a cold boot will reset this.

I'm still experimenting.

I don't know why the PHY enters bus reset mode -- maybe because after some
length of time without a bus reset after software reset->LPS->link enable,
the PHY self-initiates on the FW643e2.

In any event, it's definitely related to the delay before LPS read.

Also, #3 above explains why when I was testing the original fix for the
problem, I had so much variation in test results -- testing if
a lower wait time was effective didn't work if the PHY state machine was
already parked.

Regards,
Peter Hurley



