From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: Re: sbp2 isue in config-rom branch
In-Reply-To: <1074880375.6604.111.camel@stevek.sncorp.intranet.com>
Message-ID: <Pine.LNX.4.44.0401232109260.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 23 11:37:07 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 23 Jan 2004, Steve Kinneberg wrote:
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
You mean: csr->bus_info_len

Ivan




