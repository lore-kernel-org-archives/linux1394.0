Message-ID: <53132516.9020003@hurleysoftware.com>
Date: Sun, 02 Mar 2014 07:33:26 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140302125259.0bdc6f4d@stein>
In-Reply-To: <20140302125259.0bdc6f4d@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 06:52 AM, Stefan Richter wrote:
> On Feb 25 Peter Hurley wrote:
>> This v2 series which fixes the LSI FW323 register access failures
>> separates the software_reset() into two versions:
>> the original unmodified, software_reset(), which remains suitable for
>> ohci_remove/ohci_suspend, and a new software_reset_enable() which now
>> performs the entire sequence of
>>   software reset => wait for reset => LPS enable => wait for LPS
>> which is suitable for ohci_probe/ohci_resume.
>>
>> software_reset_enable() disables interrupts for a maximum of 100 us;
>> there is a possibility this will cause regressions with controllers
>> that fail to respond within this time limit.
>>
>> However, the reorganization of software_reset_enable() will now easily
>> accommodate a second wait for reset with interrupts enabled.
>> I left that behavior out in the hopes that it will not be necessary.
> [...]
>> Peter Hurley (3):
>>    firewire: ohci: Refactor software reset
>>    firewire: ohci: Refactor LPS enable
>>    firewire: ohci: Fix reset/LPS timing for Agere/LSI cards
>>
>>   drivers/firewire/ohci.c | 142 +++++++++++++++++++++++++++++++++---------------
>>   1 file changed, 98 insertions(+), 44 deletions(-)
>>
>
> I am not going to apply this series as it is.  First we need to apply a
> minimal fix of the LSI controller probe regression; the fix needs to go
> into all affected stable branches.

Stefan,

I'll let you decide how you want to handle the revert; the quirk changes
you added don't revert cleanly and maybe you want to keep some of those
comments you added.

> Then, the rest can be addressed with subsequent patches.

I'll wait to rebase this series on top of whatever you do there.

Regards,
Peter Hurley



