Message-ID: <3318.10.0.0.66.1113010075.squirrel@10.0.0.66>
In-Reply-To: <425445DF.2050908@s5r6.in-berlin.de>
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>   
    <1112122427.7631.19.camel@kino.dennedy.org>   
    <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>   
    <20050329202049.GL23313@phunnypharm.org>
    <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
    <425445DF.2050908@s5r6.in-berlin.de>
Subject: Re: How to debug device with 'Error parsing configrom' error?
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  8 18:28:20 2005
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have found that has something to do with power up device while it is
connected via firewire.  If I power the device first, then connect with
firewire it works.
Brian

> Brian Wagener wrote:
> ...
>> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
>> received (phyid 1, root)
>> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x803f8c66 received
>> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x817f8cd0 received
>> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID for this
>> node is 0x817f8cd0
> ...
>> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
>> received (phyid 0, root)
>> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x807f8c52 received
>> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID for this
>> node is 0x807f8c52
> ...
>> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
>> received (phyid 2, root)
>> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x807f8182 received
>> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x813f8ce4 received
>> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x827f8cd0 received
>> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID for this
>> node is 0x827f8cd0
> ...
>> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: IntEvent:
>> 00010000
>> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
>> received (phyid 0, root)
>> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID packet
>> 0x807f8c52 received
>> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID for this
>> node is 0x807f8c52
> ...
>
> 20:26:29 - one external phy detected
> 20:26:35 - no external phy
> 20:26:37 - two external phys
> 20:26:40 - no external phy
>
> If all this happened when you simply connected the external device, than
> there is probably something wrong at the physical level.
> --
> Stefan Richter
> -=====-=-=-= -=-- --==-
> http://arcgraph.de/sr/
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





