Subject: Re: sbp2 isue in config-rom branch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <Pine.LNX.4.44.0401231510180.3103-100000@c-12-118.fx.ro>
References: <Pine.LNX.4.44.0401231510180.3103-100000@c-12-118.fx.ro>
Message-Id: <1074875056.6604.89.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 20:03:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ivanm@fx.ro
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ivan,
Are you responding to a problem that someone else reported (which I
haven't seen on this list), or are you reporting a problem?

If you're reporting a problem, can you send the following information:

1. Information on the device that is failing the bus info block parsing?

2. Output of /proc/bus/ieee1394/devices before and after you comment out
the CRC checks.

3. The raw contents of the bus info block (can be obtained by doing
quadlet reads in gscanbus starting at address 0xffff-f0000400 through
address 0xffff-f0000410).


On Fri, 2004-01-23 at 05:25, Ivan Milicin wrote:
> It looks that the problem is caused in csr1212_parse_bus_info_block
> by crc1212_crc16 or crc1212_fsft_crc16, both return different values from 
> bi->crc.
> 
> If I comment this checks I can see the sbp2 device.
> 
> Ivan
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by EclipseCon 2004
> Premiere Conference on Open Tools Development and Integration
> See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> http://www.eclipsecon.org/osdn
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





