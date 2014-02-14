Message-ID: <52FE4C9F.2080005@hurleysoftware.com>
Date: Fri, 14 Feb 2014 12:04:31 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
References: <20140131183504.GC3312@redhat.com>	<52FD3901.7050708@hurleysoftware.com>
	<20140214144540.7b4b20e0@stein>
In-Reply-To: <20140214144540.7b4b20e0@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 02/14/2014 08:45 AM, Stefan Richter wrote:
> On Feb 13 Peter Hurley wrote:
>> 2) Even though this FW323 is a OHCI 1.0 device, the PHY is probably 1394a,
>
> More precisely, FW323 is an IEEE 1394a:2000 compliant link and phy, whose
> link complies with OHCI-1394 1.1 but can be configured via EEPROM to
> operate in OHCI-1394 1.0 mode.  Many (but not all) card manufactures
> configure FW323 to OHCI-1394 1.0 mode.  This includes Apple PCs and
> laptops with onboard FW323 which (as far as I am aware, all) are configured
> to OHCI-1394 1.0 by Apple.  (I don't know why FW323 offers this downgrade
> option, nor why vendors use it.)

Stefan,

Thanks for the clarification; I didn't realize the FW323 was a 1394a link
as well (because mine isn't and I don't have access to the LSI technical
manual on the link).

I saw the other report regarding the FW323 phy reg 2 being unreadable --
that should have clued me in about the link (because that phy reg 2 read
is from configure_1394a_enhancements).

Regards,
Peter Hurley




