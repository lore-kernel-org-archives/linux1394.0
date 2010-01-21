Message-ID: <4B58B66C.8090807@fnac.net>
Date: Thu, 21 Jan 2010 21:17:48 +0100
From: Paul Chavent <paul.chavent@fnac.net>
MIME-Version: 1.0
Subject: Re: /dev/fw major not constant
References: <18716909.207531264078670713.JavaMail.www@wsfrf1112>
	<4B585958.1050008@s5r6.in-berlin.de>
	<4B588B07.5030004@s5r6.in-berlin.de>
In-Reply-To: <4B588B07.5030004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>

Stefan Richter wrote:
> In recent kernels, another option --- and perhaps the best one --- is
> devtmpfs.  Then the kernel creates the device files itself; userland can
> still add symlinks or whatever.
> 
It seems the best solution. I will give it a try and see what i'am left to do in userland.

>> However, you could ask around at linux-embedded@vger.kernel.org or/and
>> linux-hotplug@vger.kernel.org what other developers of embedded systems
>> do in such cases.
> 
> If you do so, please Cc: linux1394-devel.  Responses could be of
> interest to us here too.

OK

Thanks for your idea of devtmpfs.



