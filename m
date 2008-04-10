Message-ID: <47FE5110.2000901@s5r6.in-berlin.de>
Date: Thu, 10 Apr 2008 19:40:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: agere fw323 + GOF repeaters regression
References: <20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
In-Reply-To: <20080410170425.GA12299@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Philippe De Muyter wrote:
> On Thu, Mar 27, 2008 at 11:54:55PM +0100, I wrote:
>> Given that I know now that both
>> the old old stack and the juju stack work with with my fw323 + gof repeaters,
>> but that the old old stack comes with a very old linux and that the new stack
>> is not yet ready for iidc, I think I'll have to dig in the current old stack
>> and test all the reg_write differences to make my setup work again.
> 
> I know now where the driver blocks :
> 
> the driver calls hpsb_read, which in turn calls hpsb_send_packet_and_wait,
> with a S800 speed.
> 
> I don't yet know where one selects that S800 speed, but I already see that
> hpsb_send_packet_and_wait never returns.  There is no timeout mechanism
> there :)
> 
> If I detect all S800 transmit_packet and force them to S400, the installation
> works, but that's not a general fix :(

What kernel do you use again?

I extended 1394b support in 2.6.18 to support 1394b connections with 
less than S800.

We use a speed probe because there is no better way to determine the 
actual speed of 1394b PHYs.  If the speed probe tries a too high speed, 
the request will fail immediately with evt_no_ack or how it's called.

However, since your 1394b connections are from the kernel's point of 
view behind the local node with S400, it should never try more than S400 
anyway.

The speed probe is in drivers/ieee1394/nodemgr.c::nodemgr_check_speed. 
We only probe nodes this way who have the link active flag set in their 
self ID.  Unfortunately for you, it works perfectly for me with my FW323 
based Mac mini plus a bus with 1394b S800 copper cable repeaters between 
it and other devices.
-- 
Stefan Richter
-=====-==--- -=-- -=-=-
http://arcgraph.de/sr/



