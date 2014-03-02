Message-ID: <531329DE.2000703@hurleysoftware.com>
Date: Sun, 02 Mar 2014 07:53:50 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH 4/5] firewire: core: Fix spinlock flavor in
	fw_core_handle_bus_reset()
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>	<1393278115-4269-5-git-send-email-peter@hurleysoftware.com>	<20140225015430.7b4529fa@stein>
	<20140302104849.5a1bc8c2@stein>	<53131F37.6090004@hurleysoftware.com>
	<20140302133559.7f6b0686@stein>
In-Reply-To: <20140302133559.7f6b0686@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 03/02/2014 07:35 AM, Stefan Richter wrote:
> On Mar 02 Peter Hurley wrote:
>> On 03/02/2014 04:48 AM, Stefan Richter wrote:
>>> The title shouldn't carry the term "fix".
>>> Perhaps "No need to save irq flags in bus reset handler" or something
>>> along these lines.
> [...]
>> Will redo.
>
> No need to resend just for this, unless you come up with an even better
> wording than mine.

Ok, that wording is fine.




