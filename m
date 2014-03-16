Message-ID: <53259683.1020607@hurleysoftware.com>
Date: Sun, 16 Mar 2014 08:18:11 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140226192850.GE880@redhat.com>
	<53232846.4040704@hurleysoftware.com>
In-Reply-To: <53232846.4040704@hurleysoftware.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 03/14/2014 12:03 PM, Peter Hurley wrote:
> Hi Jay,
>
> On 02/26/2014 02:28 PM, Jay Fenlason wrote:
>> however after about three hours of
>> 	rmmod firewire-ohci ; modprobe firewire-ohci ; sleep 2
>> the machine suffered a softlockup.  On the other hand firewire_ohci
>> wasn't loaded at the time, and there are no firewire functions in the
>> backtraces, so I'm tempted to blame other untested code in that
>> kernel.
>
> I think this [1] is soft lockup that happened to you on removal.
>
> On teardown, a bus reset is initiated but then the dummy driver
> is immediately swapped in so the phy programming goes to nowhere
> with a card reference held.

<replying to self>

... which wouldn't cause it to hang though, because the card reference is
presumably released in br_work, even though none of the operations
actually occur.

So, still a bug to schedule a bus reset but then remove the necessary
interface to actually perform the reset. I'll send a fix for that and
continue to research how a card reference might never be released.


> Regards,
> Peter Hurley
>
> [1]
>
> [92401.172095] modprobe        D ffff8802bfd13140     0 11550  11549 0x00000004
> [92401.172109]  ffff880256221bc8 0000000000000086 ffff8800b306f700 0000000000013140
> [92401.172118]  ffff8802997e6180 ffff880256221fd8 0000000000013140 0000000000013140
> [92401.172125]  ffff8802b3546180 ffff8802997e6180 ffff8802997e6180 ffff8802af37a018
> [92401.172134] Call Trace:
> [92401.172144]  [<ffffffff8170c229>] schedule+0x29/0x70
> [92401.172151]  [<ffffffff8170b3f4>] schedule_timeout+0x234/0x2d0
> [92401.172155]  [<ffffffff8170c1d7>] ? preempt_schedule+0x37/0x60
> [92401.172163]  [<ffffffff8100c0d6>] ? ___preempt_schedule+0x56/0xb0
> [92401.172169]  [<ffffffff8107fbc1>] ? get_parent_ip+0x11/0x50
> [92401.172174]  [<ffffffff8107fbc1>] ? get_parent_ip+0x11/0x50
> [92401.172179]  [<ffffffff8170cf67>] wait_for_completion+0x97/0x100
> [92401.172184]  [<ffffffff8170f84a>] ? _raw_spin_unlock_irqrestore+0x2a/0x60
> [92401.172190]  [<ffffffff81081ee0>] ? try_to_wake_up+0x2c0/0x2c0
> [92401.172216]  [<ffffffffa001d47c>] fw_core_remove_card+0x12c/0x170 [firewire_core]
> [92401.172223]  [<ffffffffa001d000>] ? 0xffffffffa001cfff
> [92401.172230]  [<ffffffffa001d010>] ? dummy_read_phy_reg+0x10/0x10 [firewire_core]
> [92401.172237]  [<ffffffffa001d020>] ? dummy_update_phy_reg+0x10/0x10 [firewire_core]
> [92401.172245]  [<ffffffffa001d040>] ? dummy_send_request+0x20/0x20 [firewire_core]
> [92401.172252]  [<ffffffffa001d060>] ? dummy_send_response+0x20/0x20 [firewire_core]
> [92401.172259]  [<ffffffffa001d070>] ? dummy_cancel_packet+0x10/0x10 [firewire_core]
> [92401.172266]  [<ffffffffa001d080>] ? dummy_enable_phys_dma+0x10/0x10 [firewire_core]
> [92401.172274]  [<ffffffffa0090cd0>] ? context_release+0xc0/0xc0 [firewire_ohci]
> [92401.172281]  [<ffffffffa001d0a0>] ? dummy_allocate_iso_context+0x20/0x20 [firewire_core]
> [92401.172288]  [<ffffffffa001d0b0>] ? dummy_start_iso+0x10/0x10 [firewire_core]
> [92401.172294]  [<ffffffffa001d0c0>] ? dummy_set_iso_channels+0x10/0x10 [firewire_core]
> [92401.172301]  [<ffffffffa001d0d0>] ? dummy_queue_iso+0x10/0x10 [firewire_core]
> [92401.172307]  [<ffffffffa001d0e0>] ? dummy_flush_queue_iso+0x10/0x10 [firewire_core]
> [92401.172313]  [<ffffffffa008f730>] ? context_stop+0xa0/0xa0 [firewire_ohci]
> [92401.172320]  [<ffffffffa009232b>] pci_remove+0x6b/0x2c0 [firewire_ohci]
> [92401.172328]  [<ffffffff81399096>] pci_device_remove+0x46/0xc0
> [92401.172336]  [<ffffffff8147dbcf>] __device_release_driver+0x7f/0xf0
> [92401.172342]  [<ffffffff8147e718>] driver_detach+0xc8/0xd0
> [92401.172349]  [<ffffffff8147d939>] bus_remove_driver+0x59/0xd0
> [92401.172354]  [<ffffffff8147edce>] driver_unregister+0x2e/0x60
> [92401.172358]  [<ffffffff81398af6>] pci_unregister_driver+0x26/0xa0
> [92401.172365]  [<ffffffffa0095378>] fw_ohci_cleanup+0x10/0xc98 [firewire_ohci]
> [92401.172388]  [<ffffffff810cd63e>] SyS_delete_module+0x14e/0x1f0
> [92401.172396]  [<ffffffff813676fe>] ? trace_hardirqs_on_thunk+0x3a/0x3c
> [92401.172401]  [<ffffffff817181d2>] system_call_fastpath+0x16/0x1b
>





