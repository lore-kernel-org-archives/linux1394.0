Message-ID: <46017557.1070405@s5r6.in-berlin.de>
Date: Wed, 21 Mar 2007 19:11:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.21-rc4] ieee1394: fix oops on "modprobe -r ohci1394"
	after network class_device conversion
References: <200703140642.28390.ismail@pardus.org.tr>
	<200703150249.04169.ismail@pardus.org.tr>
	<tkrat.5965dca5154c0fa2@s5r6.in-berlin.de>
	<200703210026.22825.ismail@pardus.org.tr>
In-Reply-To: <200703210026.22825.ismail@pardus.org.tr>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Ismail_D=F6nmez?= <ismail@pardus.org.tr>
Cc: Tobias Diedrich <ranma@tdiedrich.de>, Greg KH <greg@kroah.com>, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>, linux1394-devel@lists.sourceforge.net, Thomas Meyer <thomas@m3y3r.de>

Ismail Dönmez wrote:
> On Tuesday 20 March 2007 23:43:22 Stefan Richter wrote:
...
>> +#if 0
>> +	/* FIXME - Is this the correct parent device anyway? */
>>  	SET_NETDEV_DEV(dev, &host->device);
>> +#endif
...
> This also fixes the issue for me,

Thanks for confirming this. I will sent the fix to Linus soon.
-- 
Stefan Richter
-=====-=-=== --== =-=-=
http://arcgraph.de/sr/



