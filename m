Subject: Re: sbp2 isue in config-rom branch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <Pine.LNX.4.44.0401231830050.3103-100000@c-12-118.fx.ro>
References: <Pine.LNX.4.44.0401231830050.3103-100000@c-12-118.fx.ro>
Message-Id: <1074880375.6604.111.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 23 11:43:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ivanm@fx.ro
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ivan,
I finally got your first message. :)  To answer your question about
whether sbp2 and eth1394 protocols can co-exist on a 1394 bus, the
answer is they should.  If they don't then there is a bug in the code. 
eth1394 may have some problems with communicating immediately after a
bus reset.  That problem should eventually clear up when the IP layer
sends out an ARP request.

I'm cc'ing this back to the devel list in case there are others
interested in what is going on.

I'm curious if Maxtor is some how computing bogus CRCs.  If you want o
help debug this further, could you apply the patch below and let me know
what shows up in dmseg (dmesg | grep "^CSR1212 TEST")?  If not,
commenting the CRC checks out as you have done probably isn't that bid
of a deal considering that the nodemgr code in trunk and linux-2.4
branches don't verify CRCs.

Index: csr1212.c
===================================================================
--- csr1212.c   (revision 1104)
+++ csr1212.c   (working copy)
@@ -1223,6 +1223,11 @@
        if (bytes_to_quads(csr->bus_info_len - sizeof(csr1212_quad_t)) != bi->length)
                return CSR1212_EINVAL;
  
+        printk("CSR1212 TEST: bi->crc: %04x    calc CRC: %04x    msft CRC: %04x    test calc CRC: %04x",
+               bi->crc, csr1212_crc16(bi->data, bi->crc_length),
+               csr1212_msft_crc16(bi->data, bi->crc_length),
+               csr1212_crc16(bi->data, bi->crc_bus_info_len));
+
        if ((csr1212_crc16(bi->data, bi->crc_length) != bi->crc) &&
            (csr1212_msft_crc16(bi->data, bi->crc_length) != bi->crc))
                return CSR1212_EINVAL;

Also, what is your Linux box (i.e., is it big-endian or little endian)
in case I have a endian related bug in there?

Thanks for giving the config-rom branch some testing.

On Fri, 2004-01-23 at 08:59, Ivan Milicin wrote:
> On Fri, 23 Jan 2004, Steve Kinneberg wrote:
> 
> > Ivan,
> > Are you responding to a problem that someone else reported (which I
> > haven't seen on this list), or are you reporting a problem?
> > 
> > If you're reporting a problem, can you send the following information:
> I've posted earlier a problem on the list but it seems it didn't make it
> (it was my first posting). I didn't get reply so I started digging.
> 
> > 1. Information on the device that is failing the bus info block parsing?
> An external fire-wire HDD from Maxtor, model number: FWRA040PRX00.
>  
> > 2. Output of /proc/bus/ieee1394/devices before and after you comment out
> > the CRC checks.
> Before I comment out the crc checks there is no node representing the
> disk in /proc/bus/ieee1394/devices (this is what I've written in my first
> message). After commenting out the node is:
> Node[0-01:1023]  GUID[0010b9000200062e]:
>   Vendor ID: `Maxtor' [0x0010b9]
>   Capabilities: 0x0083c0
>   Bus Options:
>     IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
>     LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
>   Unit Directory 0:
>     Vendor/Model ID: Unknown [000000] / 1394 Disk Drive [000000]
>     Software Specifier ID: 00609e
>     Software Version: 010483
>     Length (in quads): 0
> 
> > 3. The raw contents of the bus info block (can be obtained by doing
> > quadlet reads in gscanbus starting at address 0xffff-f0000400 through
> > address 0xffff-f0000410).
> 400	0x042B96A2
> 404	0x31333934
> 408	0x00FF5002
> 40C	0x0010B900
> 410	0x0200062E
> 
> I hope this will help.
> 
> Ivan
> 
> > On Fri, 2004-01-23 at 05:25, Ivan Milicin wrote:
> > > It looks that the problem is caused in csr1212_parse_bus_info_block
> > > by crc1212_crc16 or crc1212_fsft_crc16, both return different values from 
> > > bi->crc.
> > > 
> > > If I comment this checks I can see the sbp2 device.
> > > 
> > > Ivan
> > > 
> > > 
> > > 
> > > -------------------------------------------------------
> > > The SF.Net email is sponsored by EclipseCon 2004
> > > Premiere Conference on Open Tools Development and Integration
> > > See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> > > http://www.eclipsecon.org/osdn
> > > _______________________________________________
> > > mailing list linux1394-devel@lists.sourceforge.net
> > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > 
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





