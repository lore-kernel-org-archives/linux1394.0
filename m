Message-ID: <479A1CBC.8000500@s5r6.in-berlin.de>
Date: Fri, 25 Jan 2008 18:30:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>		<tkrat.53606c8d2165e248@s5r6.in-berlin.de>		<4792823F.4070504@redhat.com>	<59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>	<479332D9.4010509@s5r6.in-berlin.de>
	<479764E3.5090108@redhat.com>
In-Reply-To: <479764E3.5090108@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>> But let's use the fixed timeout for now.  We can revisit this once we
>> adressed the other issues with fw-sbp2's scheduling of login/ inquiry/
>> reconnect/ logout work.  Solutions to those issues might also allow us
>> to use huge timeouts, even for other management ORBs.
> 
> Hrm. I think I'm ready to revisit this now. :)
> 
> It seems I actually *do* exceed 20s on occasion with drives hooked to my
> laptop's firewire controller, once I get past the 'giving up on config rom'
> issue. Seems to me this is just a really crappy, slow controller, but does
> seem to behave reliably when config rom reads are successful and I obey the
> full orb timeout specified in the config rom.

Just to avoid confusion:  Just now I reordered the patch queue at
linux1394-2.6.git while rebasing it to v2.6.24.  If you have a patch
which makes use of Unit_Characteristics, based on whatever tree you work
on, just send it and I'll refresh it for upstream.
-- 
Stefan Richter
-=====-==--- ---= ==--=
http://arcgraph.de/sr/



