Subject: Re: amdtp streaming problem
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
In-Reply-To: <20040427101552.04abe7df.hvilleneuve@cvds.com>
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
	 <20040420092444.1eca543f.hvilleneuve@cvds.com>
	 <1083034358.1923.60.camel@kino.dennedy.org>
	 <20040427092740.3663f7c4.hvilleneuve@cvds.com>
	 <1083073361.25289.83.camel@kino.dennedy.org>
	 <20040427101552.04abe7df.hvilleneuve@cvds.com>
Message-Id: <1083150117.1577.12.camel@62.79.102.158.adsl.arc.worldonline.dk>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 28 04:03:10 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Tue, 2004-04-27 at 16:15, Hugo Villeneuve wrote:
...
> Yes, I use the amdtp module. I will try to fix it.
> 
> Hugo.

Hugo,

I can only recommend using libiec61883 instead.  This library uses the
same transmission logic as the amdtp kernel module, but runs in
userspace and uses the new raw1394 iso api to transmit the packets.  The
raw1394 iso api is much more robust against bus resets, and could
potentially support other chipsets than just OHCI.

The libiec61883 api is quite simple, check out this amdtp transmission
example:

http://www.linux1394.org/viewcvs/libiec61883/trunk/examples/test-amdtp.c?rev=13&view=auto

To try it, check out it out from this address:

	svn://svn.linux1394.org/libiec61883/trunk

Kristian





