Subject: Re: libiec61883 amdtp changes
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050219000756.5dd5363c.hvilleneuve@cvds.com>
References: <1107618199.13371.81.camel@kino.dennedy.org>
	 <20050219000756.5dd5363c.hvilleneuve@cvds.com>
Message-Id: <1108831704.7188.30.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 19 08:52:10 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, pieterp@joow.be, Freebob-devel <Freebob-devel@lists.sourceforge.net>

On Sat, 2005-02-19 at 00:07 -0500, Hugo Villeneuve wrote:
> Hi Dan,
> 
> 	I modified my player code to support the new amdtp transmit callback.
> Everything is working fine. For the receive part, I will test it soon.

Looks like freebob guys have been flexing the receive code well.

> 	I'm sending you a patch (against subversion trunk revision 51) to add
> support for IEC-60958 format, because I now have an old FireWire
> speaker which support only this format, in addition to my other device
> which accepts AM824 data. So I was able to test both formats. Here is
> the changelog:

I closely analysed the patch, and it looks very good with no impact on
existing behaviour of raw format, so I went ahead and checked it in.

BTW, I hope everyone realizes I moved some functions from libiec61883 to
libraw1394, so I now need to release a libraw1394 1.2.0. Hopefully,
libiec61883 soon, but I will wait a little to see if more amdtp changes
arrive.





