From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: Re: sbp2 isue in config-rom branch
In-Reply-To: <1074880375.6604.111.camel@stevek.sncorp.intranet.com>
Message-ID: <Pine.LNX.4.44.0401232000460.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 10:45:12 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 23 Jan 2004, Steve Kinneberg wrote:

> I'm curious if Maxtor is some how computing bogus CRCs.  If you want o
> help debug this further, could you apply the patch below and let me know
OK, I will.

> what shows up in dmseg (dmesg | grep "^CSR1212 TEST")?  If not,
> commenting the CRC checks out as you have done probably isn't that bid
> of a deal considering that the nodemgr code in trunk and linux-2.4
> branches don't verify CRCs.
> 
> Index: csr1212.c
> ===================================================================
> --- csr1212.c   (revision 1104)
> +++ csr1212.c   (working copy)
> @@ -1223,6 +1223,11 @@
>         if (bytes_to_quads(csr->bus_info_len - sizeof(csr1212_quad_t)) != bi->length)
>                 return CSR1212_EINVAL;
>   
> +        printk("CSR1212 TEST: bi->crc: %04x    calc CRC: %04x    msft CRC: %04x    test calc CRC: %04x",
> +               bi->crc, csr1212_crc16(bi->data, bi->crc_length),
> +               csr1212_msft_crc16(bi->data, bi->crc_length),
> +               csr1212_crc16(bi->data, bi->crc_bus_info_len));
> +
>         if ((csr1212_crc16(bi->data, bi->crc_length) != bi->crc) &&
>             (csr1212_msft_crc16(bi->data, bi->crc_length) != bi->crc))
>                 return CSR1212_EINVAL;
> 
> Also, what is your Linux box (i.e., is it big-endian or little endian)
> in case I have a endian related bug in there?
Actualy I use both (a P4, and an embedded PPC405) and in both
cases the same thing happen.
 
> Thanks for giving the config-rom branch some testing.
I want to be able to acces the embedded PPC and the SBP2 device
from WinXP, so I need this.

Thanks for your help,
Ivan






