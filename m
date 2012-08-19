From: Peter Hurley <peter@hurleysoftware.com>
Date: Sun, 19 Aug 2012 15:13:30 -0400
Subject: Re: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <1345403610.7706.72.camel@thor>
References: <1345359002.6089.3.camel@thor> <20120819122759.30f9981f@stein>
In-Reply-To: <20120819122759.30f9981f@stein>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi Stefan,

On Sun, 2012-08-19 at 06:27 -0400, Stefan Richter wrote:
> On Aug 19 Peter Hurley wrote:
> > spin_lock_bh() is insufficient to prevent simultaneous access & update
> > to the list of registered bus address handlers. It is possible for the
> > list to be accessed in interrupt context, since local requests are
> > immediately dispatched from the caller's context.
>=20
> I am not aware of any IRQ handlers which would send requests...

Purely theoretical there with respect to interrupt context.

fw_send_request() does specifically document allowing calls from an
atomic context. If the caller is actually in_irq() or irqs_disabled(),
local_bh_enable() will WARN when releasing the spinlock.

An example from an early prototype that was holding a spinlock when
calling fw_send_request();

kernel: [15014.368419] ------------[ cut here ]------------
WARNING: at /home/peter/src/kernels/current/kernel/softirq.c:159 local_bh_e=
nable_ip+0x8a/0xc0()
kernel: [15014.368430] Hardware name: Precision WorkStation T5400=20=20
kernel: [15014.368492] Modules linked in: firewire_serial(O) bnep rfcomm bi=
nfmt_misc ext2 joydev coretemp kvm_intel kvm gpio_ich ppdev dcdbas hid_logi=
tech_dj snd_ctxfi hid_generic snd_pcm snd_seq_midi snd_rawmidi snd_seq_midi=
_event snd_seq microcode snd_timer snd_seq_device snd btusb bluetooth sound=
core snd_page_alloc psmouse serio_raw lpc_ich i5400_edac shpchp edac_core i=
5k_amb parport_pc mac_hid lp parport usbhid hid dm_raid45 xor dm_mirror dm_=
region_hash dm_log uas usb_storage firewire_ohci nouveau tg3 firewire_core =
crc_itu_t ttm drm_kms_helper drm i2c_algo_bit mxm_wmi video wmi [last unloa=
ded: firewire_serial]
kernel: [15014.368498] Pid: 3794, comm: kworker/3:2 Tainted: G           O =
3.5.0-1-core2 #1~precise1
kernel: [15014.368501] Call Trace:
kernel: [15014.368511]  [<ffffffff81050c2f>] warn_slowpath_common+0x7f/0xc0
kernel: [15014.368515]  [<ffffffff81050c8a>] warn_slowpath_null+0x1a/0x20
kernel: [15014.368520]  [<ffffffff81058eca>] local_bh_enable_ip+0x8a/0xc0
kernel: [15014.368527]  [<ffffffff816a7143>] _raw_spin_unlock_bh+0x23/0x30
kernel: [15014.368538]  [<ffffffffa019ba6d>] handle_exclusive_region_reques=
t+0xdd/0x140 [firewire_core]
kernel: [15014.368545]  [<ffffffffa019bcd6>] fw_core_handle_request+0x96/0x=
b1 [firewire_core]
kernel: [15014.368553]  [<ffffffffa01d5535>] handle_local_request+0x125/0x1=
60 [firewire_ohci]
kernel: [15014.368559]  [<ffffffffa01d8477>] at_context_transmit+0xa7/0xd0 =
[firewire_ohci]
kernel: [15014.368566]  [<ffffffffa01d84d5>] ohci_send_request+0x15/0x20 [f=
irewire_ohci]
kernel: [15014.368573]  [<ffffffffa019b080>] fw_send_request+0x170/0x180 [f=
irewire_core]
kernel: [15014.368579]  [<ffffffffa038f3f8>] fwtty_send_data_async.constpro=
p.18+0x98/0xc0 [firewire_serial]
kernel: [15014.368584]  [<ffffffffa038e3b0>] ? fwtty_write_room+0x80/0x80 [=
firewire_serial]
kernel: [15014.368590]  [<ffffffff81040419>] ? default_spin_lock_flags+0x9/=
0x10
kernel: [15014.368595]  [<ffffffffa038f52b>] fwserial_virt_plug_complete+0x=
10b/0x120 [firewire_serial]
kernel: [15014.368602]  [<ffffffffa03912db>] fwserial_add_peer+0x48b/0x4c0 =
[firewire_serial]
kernel: [15014.368608]  [<ffffffff81426193>] ? dev_notice+0x53/0x60
kernel: [15014.368613]  [<ffffffffa0391864>] fwserial_probe+0x554/0x600 [fi=
rewire_serial]
kernel: [15014.368619]  [<ffffffff81429bbc>] really_probe+0x6c/0x320
kernel: [15014.368624]  [<ffffffff81429ffe>] driver_probe_device+0x4e/0xb0
kernel: [15014.368628]  [<ffffffff8142a163>] __device_attach+0x53/0x60
kernel: [15014.368632]  [<ffffffff8142a110>] ? __driver_attach+0xb0/0xb0
kernel: [15014.368636]  [<ffffffff81427e8c>] bus_for_each_drv+0x5c/0x90
kernel: [15014.368640]  [<ffffffff81429f47>] device_attach+0xa7/0xc0
kernel: [15014.368646]  [<ffffffff81428fb8>] bus_probe_device+0x98/0xc0
kernel: [15014.368651]  [<ffffffff81427167>] device_add+0x357/0x480
kernel: [15014.368656]  [<ffffffff814272ae>] device_register+0x1e/0x30
kernel: [15014.368662]  [<ffffffffa019858c>] create_units+0xfc/0x180 [firew=
ire_core]
kernel: [15014.368669]  [<ffffffffa01987cf>] fw_device_refresh+0x1bf/0x230 =
[firewire_core]
kernel: [15014.368675]  [<ffffffffa0198610>] ? create_units+0x180/0x180 [fi=
rewire_core]
kernel: [15014.368681]  [<ffffffff8106f776>] process_one_work+0x116/0x4d0
kernel: [15014.368685]  [<ffffffff810704df>] worker_thread+0x15f/0x350
kernel: [15014.368689]  [<ffffffff81070380>] ? manage_workers.isra.30+0x130=
/0x130
kernel: [15014.368694]  [<ffffffff810753e3>] kthread+0x93/0xa0
kernel: [15014.368700]  [<ffffffff816b00e4>] kernel_thread_helper+0x4/0x10
kernel: [15014.368704]  [<ffffffff81075350>] ? kthread_freezable_should_sto=
p+0x70/0x70
kernel: [15014.368708]  [<ffffffff816b00e0>] ? gs_change+0x13/0x13
kernel: [15014.368710] ---[ end trace ]---

> > In addition, *any*
> > spinlock flavor will deadlock here if a local request sends another
> > local request before returning (ie., is reentrant).
>=20
> ...nor of response handlers which would send requests.  Could you point
> out where this is a problem?

Out-of-tree TTY over firewire. Still a little ways from staging
submission. I discovered this while getting a loopback tty device
working. Ultimately, it probably won't depend on this fix anyway though,
as the only place left that's reentrant will soon be replaced by kicking
off a workqueue instead.

> > Instead, use RCU read locks for non-blocking list access, and
> > RCU-flavored list add/del. As the existing api guarantees a handler
> > will not run after removal, wait for outstanding RCU locks to complete
> > before returning.
>=20
> This may nevertheless be a good change.  It is at least inflexible to call
> out of the core into upper layers with a core lock held.  I will review
> your patch in more depth when I get the time.

Ok.

> [...]
> > @@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
> >  void fw_core_remove_address_handler(struct fw_address_handler *handler)
> >  {
> >  	spin_lock_bh(&address_handler_lock);
> > -	list_del(&handler->link);
> > +	list_del_rcu(&handler->link);
> >  	spin_unlock_bh(&address_handler_lock);
> > +	synchronize_rcu();
> >  }
> >  EXPORT_SYMBOL(fw_core_remove_address_handler);
>=20
> synchronize_rcu() may sleep:  synchronize_rcu() -> wait_rcu_gp() ->
> wait_for_completion().  Which means that we
>   - must take care that fw_core_remove_address_handler() is called from
>     process context only (I think it is; but we should have another look),
>   - can and should replace spin_lock_bh() by spin_lock().
> Furthermore, address_handler_lock should perhaps be renamed to
> address_handler_list_lock since it does not serialize the handlers anymor=
e.

All the in-tree use of fw_core_remove_address_handler() is from process
context (AFAICT anyway - the sbp target uses GFP_KERNEL allocs in the
code paths where the address handler is removed so I assume it can sleep
there).

However, an even better way of addressing this would be to remove the
synchronization requirement from the api. This would necessitate change
to the way unit drivers handle device removal.

Easiest would be for unit drivers to call synchronize_rcu() themselves.
Next easiest, would be for unit drivers to replace the kfree() on their
device private data with kfree_rcu() (hopefully, the unit drivers are
already checking the state of the unit device in their handlers
anyway...).

This more explicit approach would also reinforce that the unit driver is
responsible for managing references to the unit device (eg, when storing
the device data ptr as callback data - either for transactions or for
address handlers).

Regards,
Peter Hurley



