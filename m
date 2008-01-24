Message-ID: <4798AFDA.7030304@redhat.com>
Date: Thu, 24 Jan 2008 10:33:46 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>		<tkrat.53606c8d2165e248@s5r6.in-berlin.de>		<4792823F.4070504@redhat.com>	<59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>	<479332D9.4010509@s5r6.in-berlin.de>
	<479764E3.5090108@redhat.com> <4797E613.8030001@s5r6.in-berlin.de>
In-Reply-To: <4797E613.8030001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> It seems I actually *do* exceed 20s on occasion with drives hooked to my
>> laptop's firewire controller, once I get past the 'giving up on config rom'
>> issue. Seems to me this is just a really crappy, slow controller, but does
>> seem to behave reliably when config rom reads are successful and I obey the
>> full orb timeout specified in the config rom.
> 
> Could you test whether my updated generation<->node_id patch series
> still fixes 'giving up on config rom', then post an update for this
> remaining ORB timeout issue?  Thanks,

Okay, I've done some testing with the updated patch set. Seems to work equally
well with both combinations of patches 1-3 and all four. In both cases, I do
still see some of my 30s-mgt-timeout-specified drives take > 20s for login, so
yeah, I say we go ahead and read the value off the rom and use it (with sanity
 checks, of course). I can probably put something together shortly.

-- 
Jarod Wilson
jwilson@redhat.com




