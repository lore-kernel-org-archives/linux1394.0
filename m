From: Randy Dunlap <rddunlap@osdl.org>
Message-ID: <32932.4.64.197.173.1041912548.squirrel@www.osdl.org>
Subject: Re: 2.5 status?
In-Reply-To: <20030106180930.A15353@morpheus>
References: <Pine.LNX.4.33L2.0301060952440.15416-100000@dragon.pdx.osdl.net>
        <20030106180930.A15353@morpheus>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  6 20:10:04 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dmaas@maasdigital.com
Cc: rddunlap@osdl.org, linux1394-devel@lists.sourceforge.net

> * Randy.Dunlap (rddunlap@osdl.org) wrote:
>> Can someone give me a brief 2.5(.54) status?
>> What should/should not be expected to work?
>> Is 2.5.latest a viable target currently?
>
> The Linus kernel usually lags our development a bit - we recommend trying
> the latest code from our SVN repository (instructions here
> http://www.linux1394.org/svn.html). It's a drop-in replacement for
> drivers/ieee1394 in the kernel tree.

Why does the Linus kernel lag your development?
Is that be design?  Is it desired?

> Tthe basic ohci1394 driver is pretty stable; I have a SIIG OHCI
> adapter which works fine. Of course we are interested in any bug
> reports...

OK, here's the first one, trivial, but the tarball from today
isn't quite 2.5.54-friendly.  I'll just remove line 23 and
try again.


make -f scripts/Makefile.build obj=drivers/ieee1394
drivers/ieee1394/Makefile:23: /usr/linsrc/linux-2554/Rules.make: No such file
or directory
make -f scripts/Makefile.build obj=sound/pci/ac97
make[2]: *** No rule to make target `/usr/linsrc/linux-2554/Rules.make'.  Stop.
make[1]: *** [drivers/ieee1394] Error 2
make: *** [drivers] Error 2


~Randy







