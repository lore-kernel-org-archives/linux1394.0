From: Randy Dunlap <rddunlap@osdl.org>
Message-ID: <32971.4.64.197.173.1041913500.squirrel@www.osdl.org>
Subject: Re: 2.5: more build problems
In-Reply-To: <32932.4.64.197.173.1041912548.squirrel@www.osdl.org>
References: <Pine.LNX.4.33L2.0301060952440.15416-100000@dragon.pdx.osdl.net>
        <20030106180930.A15353@morpheus>
        <32932.4.64.197.173.1041912548.squirrel@www.osdl.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  6 20:26:02 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: rddunlap@osdl.org
Cc: dmaas@maasdigital.com, linux1394-devel@lists.sourceforge.net

>> * Randy.Dunlap (rddunlap@osdl.org) wrote:
>>> Can someone give me a brief 2.5(.54) status?
>>> What should/should not be expected to work?
>>> Is 2.5.latest a viable target currently?
>>
>> The Linus kernel usually lags our development a bit - we recommend trying
>> the latest code from our SVN repository (instructions here
>> http://www.linux1394.org/svn.html). It's a drop-in replacement for
>> drivers/ieee1394 in the kernel tree.
>
>> Tthe basic ohci1394 driver is pretty stable; I have a SIIG OHCI
>> adapter which works fine. Of course we are interested in any bug
>> reports...

Here are more build problems.  This is on 2.5.54, but with
drivers/ieee1394/* replaced by a tarball that I just
downloaded from linux1394.org.


  CC      drivers/ieee1394/ieee1394_core.o
drivers/ieee1394/ieee1394_core.c: In function `ieee1394_get_chardev':
drivers/ieee1394/ieee1394_core.c:1070: warning: implicit declaration of
function `try_inc_mod_count'

  CC      drivers/ieee1394/ieee1394_transactions.o
drivers/ieee1394/ieee1394_transactions.c: In function `hpsb_get_tlabel':
drivers/ieee1394/ieee1394_transactions.c:138: warning: passing arg 1 of
`find_next_zero_bit' from incompatible pointer type
drivers/ieee1394/ieee1394_transactions.c:141: warning: passing arg 2 of
`test_and_set_bit' from incompatible pointer type
drivers/ieee1394/ieee1394_transactions.c: In function `hpsb_free_tlabel':
drivers/ieee1394/ieee1394_transactions.c:169: warning: passing arg 2 of
`test_and_clear_bit' from incompatible pointer type

  CC      drivers/ieee1394/dma.o
drivers/ieee1394/dma.c: In function `dma_region_find':
drivers/ieee1394/dma.c:160: warning: control reaches end of non-void function

  CC      drivers/ieee1394/ohci1394.o
drivers/ieee1394/ohci1394.c: In function `ohci1394_register_iso_tasklet':
drivers/ieee1394/ohci1394.c:3515: warning: passing arg 2 of `test_and_set_bit'
from incompatible pointer type
drivers/ieee1394/ohci1394.c: In function `ohci1394_unregister_iso_tasklet':
drivers/ieee1394/ohci1394.c:3551: warning: passing arg 2 of `clear_bit' from
incompatible pointer type

  LD      drivers/ieee1394/built-in.o
  LD      .tmp_vmlinux1
drivers/built-in.o: In function `ieee1394_get_chardev':
drivers/built-in.o(.text+0x91e4b): undefined reference to `try_inc_mod_count'
make: *** [.tmp_vmlinux1] Error 1

~Randy






