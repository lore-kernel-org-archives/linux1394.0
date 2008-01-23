Message-ID: <479764E3.5090108@redhat.com>
Date: Wed, 23 Jan 2008 11:01:39 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>	
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>	
	<4792823F.4070504@redhat.com>
	<59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>
	<479332D9.4010509@s5r6.in-berlin.de>
In-Reply-To: <479332D9.4010509@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Kristian Høgsberg wrote:
>> so maybe the unit characteristic entry
>> is pretty common and in any case, as Stefans logging patch shows, it's
>> easy enough to extract the max timeout.
> 
> Yes, fw-core's interface for this is quite effective. :-)
> 
>> So maybe we should just store
>> that value and use MAX(max_timeout, 20s) as the login timeout.
> 
> Well, that could be up to 127.5 seconds, so maybe cap it:
> MIN(sane_maximum, MAX(rom_value, sane_minimum)).
> 
> But let's use the fixed timeout for now.  We can revisit this once we
> adressed the other issues with fw-sbp2's scheduling of login/ inquiry/
> reconnect/ logout work.  Solutions to those issues might also allow us
> to use huge timeouts, even for other management ORBs.

Hrm. I think I'm ready to revisit this now. :)

It seems I actually *do* exceed 20s on occasion with drives hooked to my
laptop's firewire controller, once I get past the 'giving up on config rom'
issue. Seems to me this is just a really crappy, slow controller, but does
seem to behave reliably when config rom reads are successful and I obey the
full orb timeout specified in the config rom.


-- 
Jarod Wilson
jwilson@redhat.com




