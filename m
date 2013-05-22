Message-ID: <519C8EEA.4090307@mail.de>
Date: Wed, 22 May 2013 11:24:58 +0200
From: Ralf Moder <ralf.moder@mail.de>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<20130521222817.3626b59d@stein>
In-Reply-To: <20130521222817.3626b59d@stein>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, stephan.gatzka@gmail.com, tj@kernel.org, peter@hurleysoftware.com
Cc: linux1394-devel@lists.sourceforge.net


Am 21.05.2013 22:28, schrieb Stefan Richter:
> (Adding Cc: LKML and Tejun.  Not adding Ralf, I think he is subscribed.)
>
> On May 21 Stephan Gatzka wrote:
>> Hi!
>>
>> I want to keep you informed about that issue, Ralf described some month
>> ago:
>>
>> http://marc.info/?l=3Dlinux1394-devel&m=3D136152042914650&w=3D2
>>
>> We instrumented the workqueue and got a lot of insight how it works. :)
>>
>> The deadlock occurs mainly because the firewire workqueue is allocated
>> with WQ_MEM_RECLAIM. That's why a so called rescuer thread is started
>> while allocating the wq.
>>
>> This rescuer thread is responsible to keep the queue working even under
>> high memory pressure so that a memory allocation might sleep. If that
>> happens, all work of that workqueue is designated to that particular
>> rescuer thread. The work in this rescuer thread is done strictly
>> sequential. Now we have the situation that the rescuer thread runs
>> fw_device_init->read_config_rom->read_rom->fw_run_transaction.
>> fw_run_transaction blocks waiting for the completion object. This
>> completion object will be completed in bus_reset_work, but this work
>> will never executed in the rescuer thread.
>>
>> The interesting question is why the firewire wq stuff is designated to
>> the rescuer thread because we are definitely not under high memory
>> pressure. I looked into the workqueue code and  found that the work is
>> shifted to the rescuer a new worker thread could not be allocated in a
>> certain time (static bool maybe_create_worker(struct global_cwq *gcwq)
>> in workqueue.c). This timeout (MAYDAY_INITIAL_TIMEOUT) is set to 10ms.
> If I recall correctly what was written earlier in this thread, the fact
> that firewire-ohci schedules its work from IRQ context seems to matter.
> If so, then this raises the generally interesting question how to use
> workqueue as bottom half of an interrupt handler.=C2=B9  Does this necess=
itate
> separate workqueues --- one for the BH worklets and another for worklets
> that depend on the BH worklets?=C2=B2
>
> But Ralf wrote on March 12:  "Other tests have shown that even the own
> workqueue is not enough.  The deadlock also occurs here.  Not nearly as
> often, but it happens.  Only  with the tasklet can I yet be sure that the
> deadlock does not occur."  So, having a private workqueue just for this
> single BH worklet alone is still not the answer.

Newer  tests  have shown that  an own  workqueue  is sufficient  to avoid t=
he  deadlock.With great  probability,
i  made =E2=80=8B=E2=80=8Ba mistake in  my previous  tests.Maybe  I forgot =
to  save  the changed  file  or  to copy the  newly
compiled  binary  on  the  target.Definitely  I can not  reproduce the  dea=
dlock with  an  own  work  queue on our system (kernel 2.4.28
patched with Xenomai 2.6.1) now.

>
> --------
>   =C2=B9) Worklets as bottom halves --- as alternative to tasklets as bot=
tom
>      halves --- have been suggested by RT folks in the past because there
>      is more control over CPU scheduling of worklets compared to tasklets,
>      obviously.
>
>   =C2=B2) In the firewire-subsystem, we have a subsystem workqueue for va=
rious
>      work from firewire-core and occasional work from upper-layer drivers
>      IOW protocol drivers.  A while ago we converted a low-level driver I=
RQ
>      BH from tasklet to worklet in order to be able to do some sleeping
>      stuff in it. However, progress of the core and upper layer work
>      depends on the IRQ BH to be executed concurrently.
>
>> What I don't understand is that the create_worker() call is not
>> satisfied within 10ms. We run the stuff on a 400Mhz PowerPC with Xenomai
>> realtime extension. Because we have a lot of firewire participants, we
>> got a log of bus resets when starting up the whole system. Maybe we
>> spend too much time during the interrupts, but that's just a rough guess
>> right now. We will look further into that issue.
> Wait a minute --- I seem to be reading of Xenomai RT extensions for the
> first time in this thread.  Has the problem been reproduced on a mainline
> kernel too?  (Mainline plus Ralf's firewire upper layer driver maybe, but
> without any other 3rd party stuff please.  Actually the issue should be
> reproducible even without an upper layer driver performing
> fw_iso_resource_manage in fw_workqueue context, shouldn't it?)
>
>
> There was one or two /other/ reports about split transactions never
> completing, i.e. not even timing out, on the ffado-user or ffado-devel
> mailinglist:  The userland Jack audio server got stuck in
> drivers/firewire/core-cdev.c::fw_device_op_release().  However, whether
> this was the same problem or a different one altogether is not known to
> me.  There is at least one known hardware=C2=B3 bug which we do not handl=
e in
> yet which can lead to this, orthogonally to the workqueue problem which we
> are discussing here.  ---  Long story short, Ralf may possibly be the
> only one who suffers from this problem so far, which makes it even more
> important to verify whether or not this is a mainline problem.)
>
> --------
>   =C2=B3) JMB38x
>
>> Our workaround is to declare the firewire workqueue as CPU_INTENSIVE.
>> This gives a slight different execution model in the normal case (no
>> work running on the rescuer thread). Maybe it's worth to think about
>> that because some work looks rather heavy to me.
>>
>> Regards,
>>
>> Stephan
> There is quite a bit going on in firewire-ohci's and firewire-core's parts
> of self-ID-complete event handling.  But I suspect that stuff like that is
> still not in the league for which CPU_INTENSIVE was intended for
> (cryptography etc.).

Regards,

Ralf




