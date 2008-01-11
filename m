Message-ID: <4787CCCB.9030001@s5r6.in-berlin.de>
Date: Fri, 11 Jan 2008 21:08:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>	<4787C0E8.1030602@s5r6.in-berlin.de>	<tkrat.2c1f5fcc29d4eb59@s5r6.in-berlin.de>
	<4787C997.1040104@redhat.com>
In-Reply-To: <4787C997.1040104@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> One more tiny formatting nit... Multi-line comment blocks should typically be:
> 
> /*
>  * some stuff
>  * blah
>  */
> 
> Rather than:
> 
> /* some stuff
>  * blah */

Right, I actually noticed this too when I looked at the patch the first
time but then mysteriously forgot this again somehow.  :-)
-- 
Stefan Richter
-=====-==--- ---= -=-==
http://arcgraph.de/sr/



