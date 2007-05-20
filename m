Message-ID: <4650ADCC.90704@s5r6.in-berlin.de>
Date: Sun, 20 May 2007 22:21:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.21-rc4] ieee1394: fix oops on "modprobe -r ohci1394"
	after network class_device conversion
References: <200703140642.28390.ismail@pardus.org.tr>
	<200703150051.29945.ismail@pardus.org.tr>
	<45F88E8B.90403@s5r6.in-berlin.de>
	<200703150249.04169.ismail@pardus.org.tr>
	<tkrat.5965dca5154c0fa2@s5r6.in-berlin.de>
	<20070320233432.GA20228@kroah.com>
	<tkrat.f2e7e842cff5a275@s5r6.in-berlin.de>
	<4646F9F6.3040308@s5r6.in-berlin.de>
In-Reply-To: <4646F9F6.3040308@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <greg@kroah.com>
Cc: Tobias Diedrich <ranma@tdiedrich.de>, Ismail D?nmez <ismail@pardus.org.tr>, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>, linux1394-devel@lists.sourceforge.net, Thomas Meyer <thomas@m3y3r.de>

> I wrote on 2007-03-21:
>> On 20 Mar, Greg KH wrote:
>>> On Tue, Mar 20, 2007 at 10:43:22PM +0100, Stefan Richter wrote:
>>>>  	SET_MODULE_OWNER(dev);
>>>> +#if 0
>>>> +	/* FIXME - Is this the correct parent device anyway? */
>>>>  	SET_NETDEV_DEV(dev, &host->device);
>>>> +#endif
...
>>> If so, I guess this is ok for now as we can wait for the rewrite of the
>>> ieee1394 subsystem to get the linking done correctly :)
>> That's my hope too.
> 
> Alas there is some userspace breakage:
> https://bugs.gentoo.org/show_bug.cgi?id=177199

Greg, what about the ieee1394 class_device conversion patches you had in
the works?
-- 
Stefan Richter
-=====-=-=== -=-= =-=--
http://arcgraph.de/sr/



