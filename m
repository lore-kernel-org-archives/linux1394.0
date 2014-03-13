Message-ID: <53220C62.1070201@hurleysoftware.com>
Date: Thu, 13 Mar 2014 15:52:02 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2] firewire: ohci: fix probe failure with Agere/LSI
	controllers
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>	<53173618.6070105@hurleysoftware.com>	<20140306203904.256ac82a@stein>	<53219AAB.4050605@hurleysoftware.com>	<20140313145925.24db83a7@stein>	<5321E9DB.7050200@hurleysoftware.com>
	<20140313203920.4d91b481@stein>
In-Reply-To: <20140313203920.4d91b481@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>

On 03/13/2014 03:39 PM, Stefan Richter wrote:
> On Mar 13 Peter Hurley wrote:
>> On 03/13/2014 09:59 AM, Stefan Richter wrote:
>>> Incidentally, the mailman brought me a dual FW643-e2 card just yesterday
>>> (IOI FWBX2-PCIE1XE220 alias Delock 89208).  I will try to reproduce the
>>> issue as time permits.  I take it from your previous messages that it is
>>> not quite sure whether or not this is influenced by a long pause between
>>> LPS-enable and first PHY register access.
>>
>> I have _never_ observed this failure with either my original patch
>> which broke FW323 init nor my follow-up patch series which fixed the FW323
>> init breakage.
>>
>>> Until the proper cure to this rarely occurring problem with FW643-e2 is
>>> found,
>>
>> Rarely occurring to whom? Non-FW643 rev8 devices?
>
> There has been never a report against FW323, FW643, or FW643-e.
> There has been only your report against FW643-e2 (alias FW643 rev8).

Nope.

Tim Jordan's May 2011 report had identical symptoms on FW643 rev8:
http://marc.info/?l=linux1394-user&m=130576050820414&w=2

Regards,
Peter Hurley



