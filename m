Message-ID: <5107EA5B.2000704@linux-ipv6.org>
Date: Wed, 30 Jan 2013 00:27:23 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: [PATCH] staging/fwserial: Fix endian issue in unit directory.
References: <510744CA.5030109@linux-ipv6.org> <20130129090817.188c85d5@stein>
	<1359468630.4474.160.camel@thor.lan>
In-Reply-To: <1359468630.4474.160.camel@thor.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Greg Kroah-Hartmann <gregkh@linuxfoundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> [cc'ing Greg Kroah-Hartmann]
> 
> On Tue, 2013-01-29 at 09:08 +0100, Stefan Richter wrote:
>> On Jan 29 YOSHIFUJI Hideaki wrote:
:
>> Nope, this should have been an array of u32 from the beginning.  There is
>> no need to start messing around with #ifdef here.
> 
> Ok. How about this?
> 
> --- >% ---
> Subject: [PATCH] staging/fwserial: Fix endian issue in unit directory
> 
> 
> Reported-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>

I'm fine with it.
Thanks.

--yoshfuji



