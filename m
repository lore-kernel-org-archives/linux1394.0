Subject: Re: Bus reset problem in IP/1394.Linux able to ping  XP
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030423063939.22691.qmail@webmail36.rediffmail.com>
References: <20030423063939.22691.qmail@webmail36.rediffmail.com>
Message-Id: <1051201682.589.2763.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 09:29:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>, rajamd@india.hp.com

The message, "broadcast channel not available valid bit not set" occurs
in eth1394.  What's happening is that when a bus reset occurs, eth1394
shuts down its ISO receive context and then restart it on a future
packet.  Technically, that is the wrong way to do it.  It was a hack
that attempted to approximate the proper way to do things.  Somewhere in
thread on link fragmentation about a month ago, I discussed a little
more about the reset and ISO context allocation stuff.

On Tue, 2003-04-22 at 23:39, Ramanathan Ramakrishnan wrote:
> hi,
>   i am working on the eth1394 driver.We are working on some bus reset tests.after loading ieee1394.o,ohci1394.o,eth1394.o we connected two linux boxes and pinged one from other.it worked succesfully.then after a few secs removed the 1394 cable from box which was being pinged.the machine on which ping was executing threw of a message saying "broadcast channel not available valid bit not set" and dumped.we tried the same with xp with same results.Then we applied steve kinnebergs reset cleanup patch and did the same and the ping did happen sometimes and sometimes it threw of the previous "broadcast channel not available valid bit not set" message and hung but the kernel did not dump.Then we thought that there was some delay required for the bit  setting and we gave a mdelay(1000) before the channel allocation function is called in the ether1394_tx() function and we connected and we connected
> 
>  1) a linux box to another linux and started to ping  the other linux box.the ping was successful.then we pulled out the 1394 cable out of the linux box which was being pinged.after   a few seconds we connected it back to the box.here the problem starts.the first the time we tried connecting back.pinging continued succesfully after a few sec.when we repeated this,we got the following error message
> 
> "Broadcast channel not available.unable to send ip traffic.valid bit not sent.
> 
> attempting to kill tasklet".
> 
> the kernel then dumps saying "unable to reference virtual address at ...."
> 
> 2) An Linux with and XP.Here when we pull the cable out of the xp which we ping from linux and reconnect back.either of the 2 things below happend
>     a)the linux system does not throw of any error and the ping  on linux box says "destination host unreachable"
>     b)Or the previous scenario as explained in point 1 happens 
> 
> 3) when we connected linux1-linux2-xp1-xp2 and pinged a xp from a linux. pulling out a cable itself causes an error message of "broadcast channel not available ......." and the linux hanged.
> 
> 
> Does anybody have any solution to the above problem.help required urgently 
> 
> Ramanathan.R
> Hewlett Packard
> Indian Software operations
> Bangalore
> India
> 
> 
> PS:- Now a linux box succeeds in pinging an xp box and we will be soon sending out a patch for that.the problem lies in the way xp handles node_vendor_id and chip_id fields in the bus info block of config rom.we have to remove the be32_to_cpu() function and swap the indices of  host->csr.rom[] array  when calling ether1394_register_limits() function,in ether_reset_priv() function in eth1394.c file

I'll look forward to seeing your patch.  Please be sure to post it to
the list as I'm sure others will be interested in it as well.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




