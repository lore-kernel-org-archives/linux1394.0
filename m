Subject: Re: Add CSR Register
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1091626322.5783.3.camel@localhost>
References: <1091626322.5783.3.camel@localhost>
Message-Id: <1091632940.2729.3.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  4 08:23:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-08-04 at 06:32, Danilo Reinhardt wrote:
> Hello,
> 
> is it possible to add my own variable or array to the CSR space from
> kernel mode? Maybe if i modify the ohci1394 driver... 
> 
> can anyone tell me the function to add a variable to csr space?

If you are talking about adding unit directories to the ConfigROM, then
I suggest looking at config_rom.c in recent 2.6 kernels.  There you will
see how a unit directory is added for the IP over 1394 capability and
you can model your additions based on that.  Look at csr1212.h for
additional types of entries that can be added to the ConfigROM.

> 
> Bye and thanks in advance
-- 
Steve Kinneberg




