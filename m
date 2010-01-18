Date: Mon, 18 Jan 2010 20:08:09 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B546D23.4060400@s5r6.in-berlin.de>
Message-ID: <alpine.DEB.1.10.1001182001590.13177@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B546D23.4060400@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="276953968-2124381469-1263841697=:13177"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-2124381469-1263841697=:13177
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


On Mon, 18 Jan 2010, Stefan Richter wrote:

> Håkan Johansson wrote:
> [...]
>> The requirement would then be that
>> do_gettimeofday() takes more than one/two cycle_offset ticks, to not
>> trip the equality tests.
>
> We cannot rely on timing characteristics of arbitrary kernel calls.
> Either some kind of sleeping or busy delay loops will be unavoidable.

Ahh, yes.  Actually, I'm intrested in the cycle_timer for precise timing 
purposes, so it would in addition be good if one could get a nanosecond 
timestamp instead of the microsecond one.  Even nicer would be if one 
could get the two timestamps sandwiching the cycle-timer actually 
returned, or their difference, to have a handle on the precision.  With 
such a timestamp then anyhow available in the routine, one could perhaps 
limit a busy polling loop better.

Cheers,
Håkan
--276953968-2124381469-1263841697=:13177--



