Subject: Re: An idea for the nodemgr
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030523063011.50657.qmail@web12001.mail.yahoo.com>
References: <20030523063011.50657.qmail@web12001.mail.yahoo.com>
Message-Id: <1053706810.7574.4186.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 09:21:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bradley Klinkradt <b_klinkradt@yahoo.com>
Cc: Ben Collins <bcollins@debian.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-05-22 at 23:30, Bradley Klinkradt wrote:
> I am a little out of date with the current eth1394
> implementation, but as I recall it is currently
> functioning as an Ethernet emulation.  That is the ARP
> tables see the network driver as an Ethernet device,
> which does the required conversions between RFC 2734,
> and conventional Ethernet packets. Is this correct?

Yep that's still correct.  Fortunately, there's not a whole lot that
needs translating.  

> 
> I have previously attempted to use a 64-bit address
> (GUID) within the ARP tables but did not have much
> success.  This resulted in the creation of a few
> simple routines to provide address resolution routines
> which required some basic house-keeping after a bus
> reset.  But worked quite nicely.  This does mean
> throwing out the provided ARP routines...unless some
> sort of double resolution is done where the
> RFC2734-ARP resolves to an Ethernet address.  But this
> seems a little obscure and unnecessary.  

As Ben has pointed out, the Linux networking stack supports 64 bit MAC
addresses.  I think all that needs to really be done is to ensure that
the netdevice struct is set to the correct values and the ARP packet is
translated properly.  Regardless, I'll find out what really needs to be
done soon enough.

> 
> Just my 2c worth!
> 
> Regards,
> Brad
> 

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




