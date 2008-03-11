Message-ID: <47D64DB4.4020808@s5r6.in-berlin.de>
Date: Tue, 11 Mar 2008 10:15:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: optic fiber repeaters support status
References: <20080309220225.GA3411@netgate.macqel>	<47D460BB.8050705@php-site.de>	<20080309221944.GA3863@netgate.macqel>	<47D466A5.9000804@s5r6.in-berlin.de>	<20080310111133.GA8401@netgate.macqel>	<20080310113241.GA9998@netgate.macqel>	<20080310115231.GA10136@netgate.macqel>	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
In-Reply-To: <47D57BD6.9090507@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Damien Douxchamps <ddouxcha@is.naist.jp>

I wrote:
> Philippe De Muyter wrote:
>> It seems like the culprit is the FW323 chip.
>> Summary : the FW323/GOF repeater 800 combination is not supported anymore
>> at the moment (2.6.22) in linux.  IIRC it used to work with linux 2.4.21.
> 
> FWIW, I chained up
>   - Intel Mac mini; lspci: "Agere Systems FW323 (rev 61)",
>   - Unibrain 1394b repeater (3 cable ports),
>   - MacPower IceCube 800+ HDD,
>   - Unibrain Fire-i
> and did a short test with 2.6.25-rc4 and the "old" stack (only whether 
> I/O to the disk works and whether the Fire-i is recognized by the 
> ieee1394 driver's nodemgr) and the new stack (camera control and 
> reception).  Works.

PS:  The Set/Get PHY reg timeouts don't happen here.  I shall try 
something later today.
-- 
Stefan Richter
-=====-==--- --== -=-==
http://arcgraph.de/sr/



