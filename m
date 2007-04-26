Message-ID: <463086B5.7090302@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 13:02:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: agere chip and repeater (Re: regression in repeater support)
References: <20070424140906.GA23134@ingate.macqel.be>	<20070425084130.GA18188@ingate.macqel.be>	<20070425110911.GA23294@ingate.macqel.be>
	<20070425141928.GA28493@ingate.macqel.be>
In-Reply-To: <20070425141928.GA28493@ingate.macqel.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Philippe De Muyter wrote:
> My problem is not fixed, but the cause is not the driver's version, but the
> chip on the ieee1394 board :)

(I should have read the whole thread before sending that other reply...)

> My 10.2 machine was equipped with a Belkin baord with an Agere chip :
> 	Agere Systems FW323 (rev 61)
> this board does not work with my repeater.
> 
> With other boards, e.g.
> 	VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46),
> 	Texas Instruments TSB12LV26 IEEE-1394 Controller (Link),
> 	and another baord with a NEC chip
> everything is fine.

I have a PC here with Agere onboard chip but it doesn't have Linux
installed yet.  As soon as I did the installation (of Gentoo Linux,
therefore it will take long ;-) I could try to replicate this.

Still, if you saw something unusual in dmesg when using the Agere
controller, please post it.

> The following is still abnormal : with the Belkin chip with a repeater,
> the processes trying to work with ieee1394 devices are blocked and unkillable.
> 
> Philippe
> 
> On Wed, Apr 25, 2007 at 01:09:11PM +0200, Philippe De Muyter wrote:
>> Hi all,
>> 
>> I must add that it is already broken with OpenSuse 10.2 (linux-2.6.18.2-34),
>> but worked with Suse 9.0 (linux-2.4.21, the old 2.4 kernel I mentioned below)
>> 
>> Philippe

Did you test Linux 2.4 with the Agere chip + repeaters?  And it failed
now too?
-- 
Stefan Richter
-=====-=-=== -=-- ==-=-
http://arcgraph.de/sr/



