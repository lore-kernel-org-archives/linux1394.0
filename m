Message-ID: <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
Subject: Re: libiec61883 update
From: <dan@dennedy.org>
In-Reply-To: <20040924085304.0841987e.hvilleneuve@cvds.com>
References: <1093658780.8987.11.camel@localhost.localdomain>
        <20040924085304.0841987e.hvilleneuve@cvds.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 08:58:05 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hvilleneuve@cvds.com
Cc: linux1394-devel@lists.sourceforge.net

> 	I tried the new libiec61883 with local plugs, but I'm having problems
> 	when registering the new plugs. I noticed that in the kernel ieee1394
> 	source tree, there are certain plugs that are created by default.
> 	Maybe it is the reason why the new plug registration fails. I will
> 	look more into that.

I think this only happens when you are running the CMP module (required by
the amdtp module). See if it is running, and if so, unload it and see if
it now works. Thank you for the followup.








